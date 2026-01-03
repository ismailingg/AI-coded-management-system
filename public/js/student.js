let currentStudentId = '';

// Check auth at the start
const user = JSON.parse(sessionStorage.getItem('user'));
if (!user || user.ROLE !== 'STUDENT') {
    window.location.href = 'login.html';
} else {
    currentStudentId = user.USERID;
    // Wait for DOM to load before accessing elements
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initPortal);
    } else {
        initPortal();
    }
}

function initPortal() {
    document.getElementById('student-name-display').innerText = currentStudentId;
    // Hide manual login if it exists, show main content
    const loginSection = document.getElementById('login-section');
    if (loginSection) loginSection.style.display = 'none';
    
    document.getElementById('main-content').style.display = 'block';
    
    // Show dashboard view by default
    document.getElementById('dashboard-view').style.display = 'block';
    document.getElementById('registration-view').style.display = 'none';
    document.getElementById('transcript-view').style.display = 'none';
    
    // Load dashboard data
    loadStudentDashboard();
}

function loginStudent() {
    // Kept for backward compatibility if manual login is needed for testing, 
    // but usually this won't be reached due to auth check.
    const id = document.getElementById('student-id').value.trim();
    if (!id) {
        alert('Please enter a Student ID');
        return;
    }
    currentStudentId = id;
    document.getElementById('login-section').style.display = 'none';
    document.getElementById('main-content').style.display = 'block';
    document.getElementById('student-name-display').innerText = id;
    loadCourses();
}

function showSection(sectionId) {
    document.getElementById('dashboard-view').style.display = 'none';
    document.getElementById('registration-view').style.display = 'none';
    document.getElementById('transcript-view').style.display = 'none';
    
    document.getElementById(`${sectionId}-view`).style.display = 'block';
    
    if (sectionId === 'dashboard') loadStudentDashboard();
    if (sectionId === 'registration') loadCourses();
    if (sectionId === 'transcript') loadTranscript();
}

// Load Student Dashboard with Profile and Stats
async function loadStudentDashboard() {
    try {
        // Load student profile
        const profile = await fetchJSON(`${API_BASE}/student/profile/${currentStudentId}`);
        
        // Update name
        document.getElementById('student-name-display').innerText = `${profile.FIRSTNAME} ${profile.LASTNAME}`;
        
        // Hide loading, show profile
        document.getElementById('student-profile-loading').style.display = 'none';
        const profileDiv = document.getElementById('student-profile');
        profileDiv.style.display = 'block';
        
        // Render profile details - use server-provided PROGRAMNAME
        const fullProgramName = profile.PROGRAMNAME || profile.PROGRAM;
        
        profileDiv.innerHTML = `
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 1rem; margin-top: 1rem;">
                <div>
                    <strong>Student ID:</strong><br>
                    <span style="font-size: 1.1rem; color: #0056b3;">${profile.STUDENTID}</span>
                </div>
                <div>
                    <strong>Email:</strong><br>
                    <span style="font-size: 1.1rem;">${profile.EMAIL}</span>
                </div>
                <div>
                    <strong>Phone:</strong><br>
                    <span style="font-size: 1.1rem;">${profile.PHONENUMBER || '-'}</span>
                </div>
                <div>
                    <strong>Date of Birth:</strong><br>
                    <span style="font-size: 1.1rem;">${profile.DATEOFBIRTH || '-'}</span>
                </div>
                <div>
                    <strong>Program:</strong><br>
                    <span style="font-size: 1.1rem; font-weight: bold; color: #0056b3;">${fullProgramName}</span>
                </div>
                <div>
                    <strong>Admission Date:</strong><br>
                    <span style="font-size: 1.1rem;">${profile.ADMISSIONDATE || '-'}</span>
                </div>
            </div>
        `;
        
        // Update stats
        document.getElementById('student-cgpa').innerText = profile.CGPA || '0.00';
        document.getElementById('student-credits').innerText = profile.TOTALCREDITS || '0';
        document.getElementById('student-semester').innerText = profile.CURRENTSEMESTER || '1';
        
        // Load current enrollments
        const enrollments = await fetchJSON(`${API_BASE}/student/enrollments/${currentStudentId}`);
        document.getElementById('student-enrolled').innerText = enrollments.length;
        
        const enrollDiv = document.getElementById('current-enrollments');
        if (enrollments.length === 0) {
            enrollDiv.innerHTML = '<p>No active enrollments.</p>';
        } else {
            let html = `
                <table>
                    <thead>
                        <tr>
                            <th>Course</th>
                            <th>Section</th>
                            <th>Credits</th>
                            <th>Status</th>
                            <th>Approval</th>
                            <th>Grade</th>
                        </tr>
                    </thead>
                    <tbody>
            `;
            enrollments.forEach(e => {
                const statusColor = e.STATUS === 'ENROLLED' ? '#28a745' : '#6c757d';
                const approvalColor = e.APPROVALSTATUS === 'APPROVED' ? '#28a745' : 
                                     e.APPROVALSTATUS === 'PENDING' ? '#ffc107' : '#dc3545';
                html += `
                    <tr>
                        <td>${e.COURSENAME}</td>
                        <td>${e.SECTIONID}</td>
                        <td>${e.CREDITHOURS}</td>
                        <td style="color: ${statusColor}; font-weight: bold;">${e.STATUS}</td>
                        <td style="color: ${approvalColor}; font-weight: bold;">${e.APPROVALSTATUS}</td>
                        <td>${e.GRADEVALUE || '-'}</td>
                    </tr>
                `;
            });
            html += '</tbody></table>';
            enrollDiv.innerHTML = html;
        }
        
    } catch (err) {
        console.error('Error loading dashboard:', err);
        document.getElementById('student-profile-loading').innerHTML = 
            `<p class="error">Failed to load profile: ${err.message}</p>`;
    }
}

async function loadCourses() {
    showLoading('available-courses');
    try {
        // Updated to pass currentStudentId in URL
        const data = await fetchJSON(`${API_BASE}/student/courses/${currentStudentId}`);
        
        // Display Student Program Info - use server-provided programName
        const header = document.getElementById('registration-header');
        const displayName = data.programName || data.program;

        if (header) {
            header.innerHTML = `<h3>Offering for: ${displayName} - Semester ${data.semester}</h3>`;
        } else {
            // Create if doesn't exist (or prepend to container)
            const container = document.getElementById('available-courses');
            const infoDiv = document.createElement('div');
            infoDiv.id = 'registration-header';
            infoDiv.innerHTML = `<h3>Offering for: ${displayName} - Semester ${data.semester}</h3>`;
            container.parentNode.insertBefore(infoDiv, container);
        }

        renderCourses(data.courses);
    } catch (err) {
        showError('Failed to load courses: ' + err.message, 'available-courses');
    }
}

function renderCourses(courses) {
    const container = document.getElementById('available-courses');
    if (courses.length === 0) {
        container.innerHTML = '<p>No courses available for your current semester.</p>';
        return;
    }

    let html = `
        <table>
            <thead>
                <tr>
                    <th>Course ID</th>
                    <th>Name</th>
                    <th>Credits</th>
                    <th>Section</th>
                    <th>Schedule</th>
                    <th>Instructor</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
    `;

    courses.forEach(c => {
        const isAvailable = c.STATUS === 'OPEN';
        const statusClass = isAvailable ? '' : 'style="color: gray; font-style: italic;"';
        const btnDisabled = isAvailable ? '' : 'disabled';
        const btnText = c.STATUS === 'OPEN' ? 'Register' : (c.STATUS === 'FULL' ? 'Full' : 'N/A');

        html += `
            <tr ${statusClass}>
                <td>${c.COURSEID}</td>
                <td>${c.COURSENAME}</td>
                <td>${c.CREDITHOURS}</td>
                <td>${c.SECTIONID}</td>
                <td>${c.SEMESTER !== 'N/A' ? `${c.SEMESTER} ${c.YEAR}` : 'Not Offered'}</td>
                <td>${c.FACULTYNAME}</td>
                <td>
                    <button onclick="registerCourse('${c.SECTIONID}')" ${btnDisabled}>${btnText}</button>
                </td>
            </tr>
        `;
    });

    html += '</tbody></table>';
    container.innerHTML = html;
}

async function registerCourse(sectionId) {
    try {
        const result = await fetchJSON(`${API_BASE}/student/register`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ studentId: currentStudentId, sectionId })
        });
        showSuccess(result.message, 'reg-message');
        loadCourses(); // Refresh list
    } catch (err) {
        showError(err.message, 'reg-message');
    }
}

async function loadTranscript() {
    showLoading('transcript-content');
    try {
        const data = await fetchJSON(`${API_BASE}/student/transcript/${currentStudentId}`);
        renderTranscript(data);
    } catch (err) {
        showError('Failed to load transcript: ' + err.message, 'transcript-content');
    }
}

function renderTranscript(data) {
    const header = document.getElementById('transcript-header');
    const content = document.getElementById('transcript-content');
    
    header.innerHTML = `
        <div class="alert alert-success" style="background: #e9ecef; color: #333; border-color: #dee2e6;">
            <strong>CGPA:</strong> ${data.cgpa !== null ? data.cgpa : 'N/A'}
        </div>
    `;

    if (data.transcript.length === 0) {
        content.innerHTML = '<p>No academic records found.</p>';
        return;
    }

    let html = `
        <table>
            <thead>
                <tr>
                    <th>Sem/Year</th>
                    <th>Course</th>
                    <th>Credits</th>
                    <th>Grade</th>
                    <th>Points</th>
                    <th>Sem GPA</th>
                </tr>
            </thead>
            <tbody>
    `;

    data.transcript.forEach(t => {
        html += `
            <tr>
                <td>${t.SEMESTER} ${t.YEAR}</td>
                <td>${t.COURSEID} - ${t.COURSENAME}</td>
                <td>${t.CREDITHOURS}</td>
                <td>${t.GRADEVALUE || '-'}</td>
                <td>${t.POINTS !== null ? t.POINTS : '-'}</td>
                <td>${t.SEMESTERGPA !== null ? t.SEMESTERGPA : '-'}</td>
            </tr>
        `;
    });

    html += '</tbody></table>';
    content.innerHTML = html;
}
