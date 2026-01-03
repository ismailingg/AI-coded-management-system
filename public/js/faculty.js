let currentFacultyId = '';
let currentSectionId = '';

// Check auth at the start
const user = JSON.parse(sessionStorage.getItem('user'));
if (!user || user.ROLE !== 'FACULTY') {
    window.location.href = 'login.html';
} else {
    currentFacultyId = user.USERID;
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initPortal);
    } else {
        initPortal();
    }
}

function initPortal() {
    const loginSection = document.getElementById('login-section');
    if (loginSection) loginSection.style.display = 'none';
    showDashboard();
}

// Navigation
function showDashboard() {
    const loginSection = document.getElementById('login-section');
    if (loginSection) loginSection.style.display = 'none';
    
    document.getElementById('dashboard-section').style.display = 'block';
    document.getElementById('section-view').style.display = 'none';
    loadSections();
}

function switchTab(tabName) {
    // Update Tabs UI
    document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
    document.querySelector(`.tab[onclick="switchTab('${tabName}')"]`).classList.add('active');

    // Show Content
    document.querySelectorAll('.tab-content').forEach(c => c.classList.remove('active'));
    document.getElementById(`tab-${tabName}`).classList.add('active');

    // Load Data based on Tab
    if (tabName === 'students') loadStudents();
    if (tabName === 'assessments') loadAssessments();
    if (tabName === 'attendance') {
        document.getElementById('attend-date').valueAsDate = new Date();
        loadAttendanceForDate();
    }
}

// Dashboard: Load Sections with Stats
async function loadSections() {
    showLoading('sections-list');
    try {
        const sections = await fetchJSON(`${API_BASE}/faculty/sections/${currentFacultyId}`);
        const container = document.getElementById('sections-list');
        
        if (sections.length === 0) {
            container.innerHTML = '<p>No sections assigned to you.</p>';
            return;
        }

        // Load detailed stats for each section
        let html = '';
        for (const s of sections) {
            const sectionDisplay = s.SECTIONNAME ? `${s.SECTIONNAME}` : s.SECTIONID;
            const titleDisplay = s.SECTIONNAME ? `${s.SECTIONNAME} (${s.SECTIONID})` : s.SECTIONID;
            
            // Fetch students and attendance stats for this section
            const students = await fetchJSON(`${API_BASE}/faculty/students/${s.SECTIONID}`);
            const attendanceStats = await fetchJSON(`${API_BASE}/faculty/attendance-stats/${s.SECTIONID}`);
            
            html += `
                <div class="card" style="margin-bottom: 1.5rem; border-left: 4px solid #0056b3;">
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                        <div>
                            <h3 style="margin: 0;">${s.COURSENAME}</h3>
                            <p style="margin: 0.25rem 0; color: #666;">Section ${sectionDisplay} • ${s.SEMESTER} ${s.YEAR}</p>
                        </div>
                        <button onclick="openSection('${s.SECTIONID}', '${s.COURSENAME} - Section ${titleDisplay}')">Manage Section</button>
                    </div>
                    
                    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem; margin-bottom: 1rem;">
                        <div style="background: #f8f9fa; padding: 1rem; border-radius: 4px;">
                            <div style="font-size: 2rem; font-weight: bold; color: #0056b3;">${students.length}</div>
                            <div style="color: #666;">Enrolled Students</div>
                        </div>
                        <div style="background: #f8f9fa; padding: 1rem; border-radius: 4px;">
                            <div style="font-size: 2rem; font-weight: bold; color: ${attendanceStats.avgAttendance >= 75 ? '#28a745' : '#dc3545'};">${attendanceStats.avgAttendance || 0}%</div>
                            <div style="color: #666;">Avg Attendance</div>
                        </div>
                        <div style="background: #f8f9fa; padding: 1rem; border-radius: 4px;">
                            <div style="font-size: 2rem; font-weight: bold; color: #dc3545;">${attendanceStats.totalAbsences || 0}</div>
                            <div style="color: #666;">Total Absences</div>
                        </div>
                    </div>
                    
                    <details>
                        <summary style="cursor: pointer; font-weight: bold; padding: 0.5rem; background: #f8f9fa; border-radius: 4px;">
                            View Student Details
                        </summary>
                        <div style="margin-top: 1rem;">
                            ${students.length > 0 ? `
                                <table style="font-size: 0.9rem;">
                                    <thead>
                                        <tr>
                                            <th>Name</th>
                                            <th>Student ID</th>
                                            <th>Email</th>
                                            <th>Phone</th>
                                            <th>Attendance %</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        ${students.map(st => {
                                            const studentAttendance = attendanceStats.studentStats?.find(a => a.STUDENTID === st.STUDENTID);
                                            const attendancePercent = studentAttendance ? studentAttendance.ATTENDANCE_PERCENT : 0;
                                            return `
                                                <tr>
                                                    <td>${st.FIRSTNAME} ${st.LASTNAME}</td>
                                                    <td>${st.STUDENTID}</td>
                                                    <td>${st.EMAIL}</td>
                                                    <td>${st.PHONENUMBER || '-'}</td>
                                                    <td style="color: ${attendancePercent >= 75 ? '#28a745' : '#dc3545'}; font-weight: bold;">
                                                        ${attendancePercent}%
                                                    </td>
                                                </tr>
                                            `;
                                        }).join('')}
                                    </tbody>
                                </table>
                            ` : '<p>No students enrolled yet.</p>'}
                        </div>
                    </details>
                </div>
            `;
        }
        
        container.innerHTML = html;

    } catch (err) {
        console.error('Error loading sections:', err);
        showError(err.message, 'sections-list');
    }
}

function openSection(sectionId, title) {
    currentSectionId = sectionId;
    document.getElementById('course-title').innerText = title;
    document.getElementById('dashboard-section').style.display = 'none';
    document.getElementById('section-view').style.display = 'block';
    
    // Default tab
    switchTab('students');
}

// Tab 1: Students & Final Grades
async function loadStudents() {
    showLoading('students-list');
    try {
        const students = await fetchJSON(`${API_BASE}/faculty/section/${currentSectionId}/students`);
        const container = document.getElementById('students-list');
        
        if (students.length === 0) {
            container.innerHTML = '<p>No students enrolled in this section.</p>';
            return;
        }

        let html = `<table>
            <thead><tr><th>Student ID</th><th>Name</th><th>Status</th><th>Final Grade</th><th>Action</th></tr></thead>
            <tbody>`;
        
        students.forEach(s => {
            html += `<tr>
                <td>${s.STUDENTID}</td>
                <td>${s.FIRSTNAME} ${s.LASTNAME}</td>
                <td>${s.STATUS}</td>
                <td>${s.FINALGRADE || '-'}</td>
                <td>
                    <select id="final-grade-${s.ENROLLMENTID}" onchange="assignFinalGrade(${s.ENROLLMENTID}, this.value)">
                        <option value="">Assign</option>
                        <option value="A+">A+</option><option value="A">A</option>
                        <option value="B">B</option><option value="C">C</option>
                        <option value="D">D</option><option value="F">F</option>
                    </select>
                </td>
            </tr>`;
        });
        html += '</tbody></table>';
        container.innerHTML = html;
    } catch (err) {
        showError(err.message, 'students-list');
    }
}

async function assignFinalGrade(enrollmentId, gradeValue) {
    if (!gradeValue) return;
    // Simple points mapping
    const pointsMap = { 'A+': 4, 'A': 4, 'A-': 3.7, 'B+': 3.3, 'B': 3, 'B-': 2.7, 'C+': 2.3, 'C': 2, 'D': 1, 'F': 0 };
    
    try {
        await fetchJSON(`${API_BASE}/faculty/grade`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ enrollmentId, gradeValue, points: pointsMap[gradeValue] || 0 })
        });
        showSuccess('Grade saved', 'faculty-message');
    } catch (err) {
        showError(err.message, 'faculty-message');
    }
}

// Tab 2: Assessments
async function loadAssessments() {
    try {
        // Load Assessment Types
        const assessments = await fetchJSON(`${API_BASE}/faculty/section/${currentSectionId}/assessments`);
        const container = document.getElementById('assessments-list');
        const select = document.getElementById('mark-assessment');
        
        select.innerHTML = '<option value="">Select Assessment to Grade</option>';
        let html = '<ul>';
        assessments.forEach(a => {
            html += `<li>${a.ASSESSMENTNAME} (Max: ${a.TOTALMARKS})</li>`;
            select.innerHTML += `<option value="${a.ASSESSMENTID}"> ${a.ASSESSMENTNAME}</option>`;
        });
        html += '</ul>';
        container.innerHTML = html;

        // Handle Selection Change
        select.onchange = () => loadMarksEntry(select.value);

    } catch (err) {
        console.error(err);
    }
}

async function createAssessment() {
    const type = document.getElementById('new-assess-type').value;
    let name = document.getElementById('new-assess-name').value;
    const marks = document.getElementById('new-assess-marks').value;
    const weight = document.getElementById('new-assess-weight').value || 0;
    
    if (!name) {
         // Default naming if empty
         name = type + ' ' + (new Date().toLocaleDateString());
    }

    if (!marks) return alert('Enter total marks');

    try {
        await fetchJSON(`${API_BASE}/faculty/assessment`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ sectionId: currentSectionId, name, totalMarks: marks, weightage: weight })
        });
        showSuccess('Assessment created', 'faculty-message');
        document.getElementById('create-assessment-form').style.display = 'none';
        loadAssessments();
    } catch (err) {
        showError(err.message, 'faculty-message');
    }
}

function updateAssessmentNamePlaceholder() {
    const type = document.getElementById('new-assess-type').value;
    const input = document.getElementById('new-assess-name');
    if (type === 'Midterm') input.value = 'Midterm Exam';
    else if (type === 'Final') input.value = 'Final Exam';
    else input.placeholder = `e.g. ${type} 1`;
}

function showCreateAssessment() {
    document.getElementById('create-assessment-form').style.display = 'block';
}

async function initStandardAssessments() {
    if (!confirm('This will create standard assessments (Mid 20%, Assign 15%, Quiz 15%, Final 50%). Continue?')) return;
    
    try {
        await fetchJSON(`${API_BASE}/faculty/assessment/init`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ sectionId: currentSectionId })
        });
        showSuccess('Standard scheme initialized', 'faculty-message');
        loadAssessments();
    } catch (err) {
        showError(err.message, 'faculty-message');
    }
}

async function calculateFinalGrades() {
    if (!confirm('This will calculate final grades for all students based on entered marks and weights. This will overwrite existing final grades. Continue?')) return;

    try {
        const result = await fetchJSON(`${API_BASE}/faculty/grades/calculate`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ sectionId: currentSectionId })
        });
        showSuccess(result.message, 'faculty-message');
        // Refresh students list to show new grades
        loadStudents(); 
    } catch (err) {
        showError(err.message, 'faculty-message');
    }
}

async function loadMarksEntry(assessmentId) {
    if (!assessmentId) return;
    const container = document.getElementById('marks-entry-list');
    showLoading('marks-entry-list');

    try {
        // Load Students and Existing Marks
        const [students, marks] = await Promise.all([
            fetchJSON(`${API_BASE}/faculty/section/${currentSectionId}/students`),
            fetchJSON(`${API_BASE}/faculty/section/${currentSectionId}/marks`) // This endpoint returns all marks for section
        ]);

        let html = `<table><thead><tr><th>Student</th><th>Marks</th><th>Action</th></tr></thead><tbody>`;
        
        students.forEach(s => {
            // Find mark for this student and this assessment
            const markEntry = marks.find(m => m.ENROLLMENTID == s.ENROLLMENTID && m.ASSESSMENTID == assessmentId);
            const currentMark = markEntry ? markEntry.MARKSOBTAINED : '';

            html += `<tr>
                <td>${s.FIRSTNAME} ${s.LASTNAME}</td>
                <td><input type="number" id="mark-${s.ENROLLMENTID}" value="${currentMark}" style="width: 60px;"></td>
                <td><button onclick="saveMark(${assessmentId}, ${s.ENROLLMENTID})">Save</button></td>
            </tr>`;
        });
        html += '</tbody></table>';
        container.innerHTML = html;

    } catch (err) {
        showError(err.message, 'marks-entry-list');
    }
}

async function saveMark(assessmentId, enrollmentId) {
    const marks = document.getElementById(`mark-${enrollmentId}`).value;
    try {
        await fetchJSON(`${API_BASE}/faculty/marks`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ assessmentId, enrollmentId, marks })
        });
        showSuccess('Mark saved', 'faculty-message');
    } catch (err) {
        showError(err.message, 'faculty-message');
    }
}

// Tab 3: Attendance
async function loadAttendanceForDate() {
    const date = document.getElementById('attend-date').value;
    if (!date) return;
    
    const container = document.getElementById('attendance-list');
    showLoading('attendance-list');

    try {
        // Load Students
        const students = await fetchJSON(`${API_BASE}/faculty/section/${currentSectionId}/students`);
        
        let html = `<table><thead><tr><th>Student</th><th>Status</th></tr></thead><tbody>`;
        
        students.forEach(s => {
            html += `<tr>
                <td>${s.FIRSTNAME} ${s.LASTNAME}</td>
                <td>
                    <button onclick="markAttendance(${s.ENROLLMENTID}, '${date}', 'PRESENT')" style="background:#28a745">P</button>
                    <button onclick="markAttendance(${s.ENROLLMENTID}, '${date}', 'ABSENT')" style="background:#dc3545">A</button>
                    <button onclick="markAttendance(${s.ENROLLMENTID}, '${date}', 'LATE')" style="background:#ffc107;color:black">L</button>
                </td>
            </tr>`;
        });
        html += '</tbody></table>';
        container.innerHTML = html;

    } catch (err) {
        showError(err.message, 'attendance-list');
    }
}

async function markAttendance(enrollmentId, date, status) {
    try {
        await fetchJSON(`${API_BASE}/faculty/attendance`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ sectionId: currentSectionId, enrollmentId, date, status })
        });
        showSuccess(`Marked ${status}`, 'faculty-message');
    } catch (err) {
        showError(err.message, 'faculty-message');
    }
}
