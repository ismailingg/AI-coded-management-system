// Check auth at the start
const user = JSON.parse(sessionStorage.getItem('user'));
const SECTION_IDS = [
    'pending-section',
    'add-user-section',
    'remove-user-section',
    'manage-sections-section',
    'view-users-section'
];
let navigationInitialized = false;
let utilityButtonsInitialized = false;
if (!user || user.ROLE !== 'ADMIN') {
    window.location.href = 'login.html';
} else {
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initPortal);
    } else {
        initPortal();
    }
}

function initPortal() {
    // Hide any potential login sections or non-default views
    const loginSection = document.getElementById('login-section');
    if (loginSection) loginSection.style.display = 'none';

    setupNavigation();
    setupUtilityButtons();
    showPending();
}

function setActiveSection(targetId) {
    SECTION_IDS.forEach(id => {
        const section = document.getElementById(id);
        if (!section) return;
        section.style.display = id === targetId ? 'block' : 'none';
    });
}

function setupNavigation() {
    if (navigationInitialized) return;
    navigationInitialized = true;

    const navHandlers = [
        { id: 'nav-dashboard', handler: showPending },
        { id: 'nav-add-user', handler: showAddUser },
        { id: 'nav-remove-user', handler: showRemoveUser },
        { id: 'nav-manage-sections', handler: showManageSections },
        { id: 'nav-view-users', handler: showViewUsers },
        { id: 'nav-promote', handler: promoteStudents }
    ];

    navHandlers.forEach(({ id, handler }) => {
        const anchor = document.getElementById(id);
        if (!anchor) return;
        anchor.addEventListener('click', event => {
            event.preventDefault();
            handler();
        });
    });

    const logoutLink = document.getElementById('nav-logout');
    if (logoutLink) {
        logoutLink.addEventListener('click', event => {
            event.preventDefault();
            sessionStorage.clear();
            window.location.href = 'login.html';
        });
    }
}

function setupUtilityButtons() {
    if (utilityButtonsInitialized) return;
    utilityButtonsInitialized = true;

    const cancelButtons = ['cancel-add-user', 'cancel-remove-user', 'cancel-manage-sections'];
    cancelButtons.forEach(id => {
        const button = document.getElementById(id);
        if (!button) return;
        button.addEventListener('click', event => {
            event.preventDefault();
            showPending();
        });
    });
}

// Navigation Functions
function showAddUser() {
    console.log('Showing Add User');
    setActiveSection('add-user-section');
    loadDepartments();
    toggleRoleFields();
}

function showPending() {
    console.log('Showing Pending');
    setActiveSection('pending-section');
    loadPendingEnrollments();
}

function showRemoveUser() {
    console.log('Showing Remove User');
    setActiveSection('remove-user-section');
}

function showManageSections() {
    console.log('Showing Manage Sections');
    setActiveSection('manage-sections-section');
    loadCourses();
    loadFaculty();
    loadSections(); // Load existing sections
}

function showViewUsers() {
    console.log('Showing View Users');
    setActiveSection('view-users-section');
    loadStudentsList(); // Default view
}

async function promoteStudents() {
    const minGpa = prompt("Enter minimum GPA for promotion (e.g., 2.0 for approx 50%):", "2.0");
    if (minGpa === null) return; // Cancelled

    if (isNaN(minGpa) || minGpa < 0 || minGpa > 4.0) {
        alert("Please enter a valid GPA between 0.0 and 4.0");
        return;
    }

    try {
        const result = await fetchJSON(`${API_BASE}/admin/promote`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ minGpa: parseFloat(minGpa) })
        });
        alert(result.message);
        // Optionally refresh pending or other views if affected
    } catch (err) {
        alert('Promotion failed: ' + err.message);
    }
}

// User Management Functions
async function loadDepartments() {
    const deptSelect = document.getElementById('new-dept');
    if (deptSelect.options.length > 1) return; // Already loaded

    try {
        const departments = await fetchJSON(`${API_BASE}/admin/departments`);
        deptSelect.innerHTML = '<option value="">Select Department</option>';
        departments.forEach(d => {
            deptSelect.innerHTML += `<option value="${d.DEPARTMENTID}">${d.DEPARTMENTNAME}</option>`;
        });
    } catch (err) {
        console.error('Failed to load departments', err);
        deptSelect.innerHTML = '<option value="">Error loading departments</option>';
    }
}

function toggleRoleFields() {
    const role = document.getElementById('new-role').value;
    const idInput = document.getElementById('new-userid');
    const studentFields = document.getElementById('student-fields');
    const facultyFields = document.getElementById('faculty-fields');
    
    if (role === 'STUDENT') {
        idInput.placeholder = 'e.g., 23K-1234 or 24K-1234';
        studentFields.style.display = 'block';
        facultyFields.style.display = 'none';
    } else {
        idInput.placeholder = 'e.g., FAC1234';
        studentFields.style.display = 'none';
        facultyFields.style.display = 'block';
    }
}

async function registerUser() {
    const role = document.getElementById('new-role').value;
    const userId = document.getElementById('new-userid').value.trim();
    const password = document.getElementById('new-password').value.trim();
    const email = document.getElementById('new-email').value.trim();
    const firstName = document.getElementById('new-fname').value.trim();
    const lastName = document.getElementById('new-lname').value.trim();
    const phoneNumber = document.getElementById('new-phone').value.trim();

    // Validation
    if (!userId || !password || !email || !firstName || !lastName) {
        showError('All common fields are required', 'add-user-message');
        return;
    }

    let additionalData = {};
    if (role === 'STUDENT') {
        const dob = document.getElementById('new-dob').value;
        const admissionDate = document.getElementById('new-adm-date').value;
        const semester = document.getElementById('new-semester').value;
        const program = document.getElementById('new-program').value;
        
        if (!dob || !admissionDate) {
            showError('Date of Birth and Admission Date are required for students', 'add-user-message');
            return;
        }
        if (!program) {
            showError('Program is required for students', 'add-user-message');
            return;
        }
        if (!userId.match(/^\d{2}K-\d{4}$/)) {
            showError('Invalid Student ID format (Use: YYK-XXXX)', 'add-user-message');
            return;
        }
        additionalData = { dob, admissionDate, semester, program };
    } else {
        const designation = document.getElementById('new-designation').value.trim();
        const specialization = document.getElementById('new-specialization').value.trim();
        if (!designation) {
            showError('Designation is required for faculty', 'add-user-message');
            return;
        }
        if (!userId.startsWith('FAC')) {
            showError('Invalid Faculty ID format (Must start with FAC)', 'add-user-message');
            return;
        }
        additionalData = { designation, specialization };
    }

    try {
        const result = await fetchJSON(`${API_BASE}/admin/register`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({
                role,
                userId,
                password,
                email,
                firstName,
                lastName,
                phoneNumber,
                ...additionalData
            })
        });

        showSuccess(result.message, 'add-user-message');
        
        // Clear form
        document.querySelectorAll('#add-user-section input').forEach(input => input.value = '');
        document.getElementById('new-role').value = 'STUDENT';
        document.getElementById('new-dept').value = '';
        toggleRoleFields();

    } catch (err) {
        showError(err.message, 'add-user-message');
    }
}

// Enrollment Management Functions
async function loadPendingEnrollments() {
    showLoading('pending-list');
    try {
        const enrollments = await fetchJSON(`${API_BASE}/admin/pending`);
        renderPending(enrollments);
    } catch (err) {
        showError('Failed to load pending enrollments: ' + err.message, 'pending-list');
    }
}

function renderPending(enrollments) {
    const container = document.getElementById('pending-list');
    if (enrollments.length === 0) {
        container.innerHTML = '<p>No pending enrollments to review.</p>';
        return;
    }

    let html = `
        <table>
            <thead>
                <tr>
                    <th>Enrollment ID</th>
                    <th>Student</th>
                    <th>Course</th>
                    <th>Section</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
    `;

    enrollments.forEach(e => {
        html += `
            <tr>
                <td>${e.ENROLLMENTID}</td>
                <td>${e.STUDENTNAME} (${e.STUDENTID})</td>
                <td>${e.COURSENAME}</td>
                <td>${e.SECTIONID}</td>
                <td>
                    <button onclick="approveEnrollment(${e.ENROLLMENTID})">Approve</button>
                    <button class="danger" onclick="rejectEnrollment(${e.ENROLLMENTID})">Reject</button>
                </td>
            </tr>
        `;
    });

    html += '</tbody></table>';
    container.innerHTML = html;
}

async function approveEnrollment(enrollmentId) {
    if (!confirm('Are you sure you want to approve this enrollment?')) return;
    
    try {
        const result = await fetchJSON(`${API_BASE}/admin/approve`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ enrollmentId })
        });
        showSuccess(result.message, 'admin-message');
        loadPendingEnrollments();
    } catch (err) {
        showError(err.message, 'admin-message');
    }
}

async function rejectEnrollment(enrollmentId) {
    if (!confirm('Are you sure you want to reject this enrollment?')) return;

    try {
        const result = await fetchJSON(`${API_BASE}/admin/reject`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ enrollmentId })
        });
        showSuccess(result.message, 'admin-message');
        loadPendingEnrollments();
    } catch (err) {
        showError(err.message, 'admin-message');
    }
}

async function removeUser() {
    const userId = document.getElementById('remove-userid').value.trim();
    if (!userId) {
        showError('Please enter a User ID', 'remove-user-message');
        return;
    }

    if (!confirm(`Are you sure you want to PERMANENTLY DELETE user ${userId}?`)) {
        return;
    }

    try {
        const result = await fetchJSON(`${API_BASE}/admin/user/${userId}`, {
            method: 'DELETE'
        });
        
        showSuccess(result.message, 'remove-user-message');
        document.getElementById('remove-userid').value = '';
    } catch (err) {
        showError(err.message, 'remove-user-message');
    }
}

// Section Management
async function loadCourses() {
    const courseSelect = document.getElementById('sec-course');
    if (courseSelect.options.length > 1) return; 

    try {
        const courses = await fetchJSON(`${API_BASE}/admin/courses`);
        courseSelect.innerHTML = '<option value="">Select Course</option>';
        courses.forEach(c => {
            courseSelect.innerHTML += `<option value="${c.COURSEID}">${c.COURSENAME}</option>`;
        });
    } catch (err) {
        showError('Failed to load courses', 'section-message');
    }
}

async function loadFaculty() {
    const facultySelect = document.getElementById('sec-faculty');
    if (facultySelect.options.length > 1) return;

    try {
        const faculty = await fetchJSON(`${API_BASE}/admin/faculty`);
        facultySelect.innerHTML = '<option value="">Select Faculty</option>';
        faculty.forEach(f => {
            facultySelect.innerHTML += `<option value="${f.FACULTYID}">${f.FIRSTNAME} ${f.LASTNAME}</option>`;
        });
    } catch (err) {
        showError('Failed to load faculty', 'section-message');
    }
}

async function createSection() {
    const courseId = document.getElementById('sec-course').value;
    const facultyId = document.getElementById('sec-faculty').value;
    const semester = document.getElementById('sec-semester').value;
    const year = document.getElementById('sec-year').value;
    const sectionName = document.getElementById('sec-name').value.trim().toUpperCase();
    const capacity = parseInt(document.getElementById('sec-capacity').value);

    if (!courseId || !facultyId || !year || !sectionName || !capacity) {
        showError('All fields are required', 'section-message');
        return;
    }

    if (capacity < 1 || capacity > 200) {
        showError('Capacity must be between 1 and 200', 'section-message');
        return;
    }

    try {
        const result = await fetchJSON(`${API_BASE}/admin/section`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({
                courseId, facultyId, semester, year, sectionName, capacity
            })
        });
        showSuccess(result.message, 'section-message');
        document.getElementById('sec-name').value = ''; // clear only name for quick add
        loadSections(); // Reload sections list
    } catch (err) {
        showError(err.message, 'section-message');
    }
}

// View Users Functions
async function loadStudentsList() {
    const container = document.getElementById('users-list-container');
    showLoading('users-list-container');
    try {
        const students = await fetchJSON(`${API_BASE}/admin/students-list`);
        console.log('Loaded students:', students);
        renderStudentsTable(students);
    } catch (err) {
        console.error('Failed to load students:', err);
        container.innerHTML = `<p class="error">Failed to load students: ${err.message}</p>`;
    }
}

async function loadFacultyList() {
    const container = document.getElementById('users-list-container');
    showLoading('users-list-container');
    try {
        const faculty = await fetchJSON(`${API_BASE}/admin/faculty-list`);
        renderFacultyTable(faculty);
    } catch (err) {
        container.innerHTML = `<p class="error">Failed to load faculty: ${err.message}</p>`;
    }
}

// Helper to safely get property case-insensitively
function getVal(obj, key) {
    if (!obj) return '';
    return obj[key] || obj[key.toUpperCase()] || obj[key.toLowerCase()] || '';
}

function renderStudentsTable(students) {
    const container = document.getElementById('users-list-container');
    if (!students || students.length === 0) {
        container.innerHTML = '<p>No students found.</p>';
        return;
    }

    // Debug: Log keys of first student to check casing
    console.log('Student Keys:', JSON.stringify(Object.keys(students[0])));

    let html = `
        <h3>All Students</h3>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Program</th>
                            <th>Sem</th>
                            <th>Password</th>
                </tr>
            </thead>
            <tbody>
    `;

    students.forEach(s => {
        html += `
            <tr>
                <td>${getVal(s, 'StudentID')}</td>
                <td>${getVal(s, 'FirstName')} ${getVal(s, 'LastName')}</td>
                <td>${getVal(s, 'Email')}</td>
                <td>${getVal(s, 'PhoneNumber') || '-'}</td>
                <td>${getVal(s, 'Program') || '-'}</td>
                <td>${getVal(s, 'CurrentSemester')}</td>
                <td>${getVal(s, 'Password') || '****'}</td>
            </tr>
        `;
    });

    html += '</tbody></table>';
    container.innerHTML = html;
}

function renderFacultyTable(faculty) {
    const container = document.getElementById('users-list-container');
    if (!faculty || faculty.length === 0) {
        container.innerHTML = '<p>No faculty found.</p>';
        return;
    }

    // Debug: Log keys
    console.log('Faculty Keys:', JSON.stringify(Object.keys(faculty[0])));

    let html = `
        <h3>All Faculty</h3>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Department</th>
                    <th>Designation</th>
                </tr>
            </thead>
            <tbody>
    `;

    faculty.forEach(f => {
        html += `
            <tr>
                <td>${getVal(f, 'FacultyID')}</td>
                <td>${getVal(f, 'FirstName')} ${getVal(f, 'LastName')}</td>
                <td>${getVal(f, 'Email')}</td>
                <td>${getVal(f, 'DepartmentName')}</td>
                <td>${getVal(f, 'Designation')}</td>
            </tr>
        `;
    });

    html += '</tbody></table>';
    container.innerHTML = html;
}

// ============================================
// SECTION MANAGEMENT FUNCTIONS
// ============================================

async function loadSections() {
    const semester = document.getElementById('filter-semester').value;
    const year = document.getElementById('filter-year').value;
    const container = document.getElementById('sections-list');
    
    showLoading('sections-list');
    
    try {
        const params = new URLSearchParams();
        if (semester && semester !== 'ALL') params.append('semester', semester);
        if (year) params.append('year', year);
        
        const sections = await fetchJSON(`${API_BASE}/admin/sections?${params.toString()}`);
        console.log('Loaded sections:', sections);
        renderSectionsTable(sections);
    } catch (err) {
        console.error('Failed to load sections:', err);
        container.innerHTML = `<p class="error">Failed to load sections: ${err.message}</p>`;
    }
}

function renderSectionsTable(sections) {
    const container = document.getElementById('sections-list');
    
    if (!sections || sections.length === 0) {
        container.innerHTML = '<p>No sections found for the selected filters.</p>';
        return;
    }

    let html = `
        <table>
            <thead>
                <tr>
                    <th>Section ID</th>
                    <th>Course</th>
                    <th>Faculty</th>
                    <th>Semester/Year</th>
                    <th>Section</th>
                    <th>Enrollment</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
    `;

    sections.forEach(sec => {
        const enrollmentPercent = sec.CAPACITY > 0 ? Math.round((sec.ENROLLMENTCOUNT / sec.CAPACITY) * 100) : 0;
        const enrollmentClass = enrollmentPercent >= 90 ? 'error' : enrollmentPercent >= 70 ? 'warning' : 'success';
        
        html += `
            <tr>
                <td>${getVal(sec, 'SECTIONID')}</td>
                <td>${getVal(sec, 'COURSEID')} - ${getVal(sec, 'COURSENAME')}</td>
                <td>
                    <select id="faculty-${sec.SECTIONID}" onchange="updateSectionFaculty('${sec.SECTIONID}')">
                        <option value="">Unassigned</option>
                    </select>
                </td>
                <td>${getVal(sec, 'SEMESTER')} ${getVal(sec, 'YEAR')}</td>
                <td>${getVal(sec, 'SECTIONNAME')}</td>
                <td>
                    <span class="${enrollmentClass}">
                        ${getVal(sec, 'ENROLLMENTCOUNT')} / ${getVal(sec, 'CAPACITY')}
                        (${enrollmentPercent}%)
                    </span>
                </td>
                <td>
                    <button class="small-btn" onclick="editSectionCapacity('${sec.SECTIONID}', ${sec.CAPACITY})">Edit Capacity</button>
                    <button class="small-btn danger" onclick="deleteSection('${sec.SECTIONID}')">Delete</button>
                </td>
            </tr>
        `;
    });

    html += '</tbody></table>';
    container.innerHTML = html;
    
    // Load faculty dropdown options for each section
    sections.forEach(sec => {
        populateFacultyDropdown(sec.SECTIONID, sec.FACULTYID);
    });
}

async function populateFacultyDropdown(sectionId, currentFacultyId) {
    try {
        const faculty = await fetchJSON(`${API_BASE}/admin/faculty-list`);
        const dropdown = document.getElementById(`faculty-${sectionId}`);
        if (!dropdown) return;
        
        dropdown.innerHTML = '<option value="">Unassigned</option>';
        faculty.forEach(f => {
            const selected = f.FacultyID === currentFacultyId ? 'selected' : '';
            dropdown.innerHTML += `<option value="${f.FacultyID}" ${selected}>${f.FirstName} ${f.LastName} (${f.FacultyID})</option>`;
        });
    } catch (err) {
        console.error('Failed to load faculty for dropdown:', err);
    }
}

async function updateSectionFaculty(sectionId) {
    const dropdown = document.getElementById(`faculty-${sectionId}`);
    const facultyId = dropdown.value;
    
    if (!confirm(`Assign ${dropdown.options[dropdown.selectedIndex].text} to this section?`)) {
        dropdown.selectedIndex = 0; // Reset if cancelled
        return;
    }
    
    try {
        const result = await fetchJSON(`${API_BASE}/admin/section/${sectionId}/faculty`, {
            method: 'PUT',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ facultyId: facultyId || null })
        });
        showSuccess(result.message, 'section-message');
        loadSections(); // Reload to reflect changes
    } catch (err) {
        showError(err.message, 'section-message');
        loadSections(); // Reload to reset dropdowns
    }
}

async function editSectionCapacity(sectionId, currentCapacity) {
    const newCapacity = prompt(`Enter new capacity for section ${sectionId}:`, currentCapacity);
    
    if (newCapacity === null) return; // Cancelled
    
    const capacity = parseInt(newCapacity);
    if (isNaN(capacity) || capacity < 1 || capacity > 200) {
        alert('Please enter a valid capacity between 1 and 200');
        return;
    }
    
    try {
        const result = await fetchJSON(`${API_BASE}/admin/section/${sectionId}/capacity`, {
            method: 'PUT',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ capacity })
        });
        showSuccess(result.message, 'section-message');
        loadSections(); // Reload to reflect changes
    } catch (err) {
        showError(err.message, 'section-message');
    }
}

async function deleteSection(sectionId) {
    if (!confirm(`Are you sure you want to delete section ${sectionId}? This will drop all student enrollments in this section.`)) {
        return;
    }
    
    try {
        const result = await fetchJSON(`${API_BASE}/admin/section/${sectionId}`, {
            method: 'DELETE'
        });
        showSuccess(result.message, 'section-message');
        loadSections(); // Reload to reflect changes
    } catch (err) {
        showError(err.message, 'section-message');
    }
}
