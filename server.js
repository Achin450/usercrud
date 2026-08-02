const express = require('express');
const path = require('path');
const bcrypt = require('bcryptjs');

const app = express();
const PORT = process.env.PORT || 3000;

// Set up view engine and static assets
app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));
app.use(express.static(path.join(__dirname, 'public')));
app.use(express.urlencoded({ extended: true }));
app.use(express.json());

// In-Memory Data Store populated with schema.sql sample records
let nextId = 13;
let users = [
    { id: 1, name: 'Alexander Pierce', email: 'alexander.pierce@example.com', password: bcrypt.hashSync('Password123!', 10), created_at: new Date(Date.now() - 10 * 86400000) },
    { id: 2, name: 'Sophia Montgomery', email: 'sophia.montgomery@example.com', password: bcrypt.hashSync('Password123!', 10), created_at: new Date(Date.now() - 8 * 86400000) },
    { id: 3, name: 'Marcus Vance', email: 'marcus.vance@example.com', password: bcrypt.hashSync('Password123!', 10), created_at: new Date(Date.now() - 7 * 86400000) },
    { id: 4, name: 'Elena Rostova', email: 'elena.rostova@example.com', password: bcrypt.hashSync('Password123!', 10), created_at: new Date(Date.now() - 5 * 86400000) },
    { id: 5, name: 'David Chen', email: 'david.chen@example.com', password: bcrypt.hashSync('Password123!', 10), created_at: new Date(Date.now() - 4 * 86400000) },
    { id: 6, name: 'Sarah Jenkins', email: 'sarah.jenkins@example.com', password: bcrypt.hashSync('Password123!', 10), created_at: new Date(Date.now() - 3 * 86400000) },
    { id: 7, name: 'Robert Taylor', email: 'robert.taylor@example.com', password: bcrypt.hashSync('Password123!', 10), created_at: new Date(Date.now() - 2 * 86400000) },
    { id: 8, name: 'Emily Watson', email: 'emily.watson@example.com', password: bcrypt.hashSync('Password123!', 10), created_at: new Date(Date.now() - 1 * 86400000) },
    { id: 9, name: 'Michael Sterling', email: 'michael.sterling@example.com', password: bcrypt.hashSync('Password123!', 10), created_at: new Date(Date.now() - 3600000) },
    { id: 10, name: 'Jessica Alba', email: 'jessica.alba@example.com', password: bcrypt.hashSync('Password123!', 10), created_at: new Date(Date.now() - 1800000) },
    { id: 11, name: 'Lucas Rodriguez', email: 'lucas.rodriguez@example.com', password: bcrypt.hashSync('Password123!', 10), created_at: new Date(Date.now() - 900000) },
    { id: 12, name: 'Olivia Martinez', email: 'olivia.martinez@example.com', password: bcrypt.hashSync('Password123!', 10), created_at: new Date() }
];

// Helper: Filter, Sort, Paginate
function getFilteredUsers(search, sortBy = 'id', sortOrder = 'DESC') {
    let result = [...users];

    if (search && search.trim() !== '') {
        const query = search.trim().toLowerCase();
        result = result.filter(u => 
            u.name.toLowerCase().includes(query) || 
            u.email.toLowerCase().includes(query)
        );
    }

    result.sort((a, b) => {
        let valA = a[sortBy];
        let valB = b[sortBy];

        if (sortBy === 'name' || sortBy === 'email') {
            valA = valA.toLowerCase();
            valB = valB.toLowerCase();
        } else if (sortBy === 'created_at') {
            valA = new Date(valA).getTime();
            valB = new Date(valB).getTime();
        }

        if (valA < valB) return sortOrder === 'ASC' ? -1 : 1;
        if (valA > valB) return sortOrder === 'ASC' ? 1 : -1;
        return 0;
    });

    return result;
}

// Global flash middleware (session mock via query params)
app.use((req, res, next) => {
    res.locals.flashMessage = req.query.flashMessage || null;
    res.locals.flashType = req.query.flashType || 'info';
    next();
});

// Dashboard
app.get(['/', '/index'], (req, res) => {
    const totalUsers = users.length;
    const dbConnected = true;
    const recentUsers = [...users].sort((a, b) => new Date(b.created_at) - new Date(a.created_at)).slice(0, 5);

    res.render('index', {
        totalUsers,
        dbConnected,
        recentUsers
    });
});

// User Directory
app.get('/list', (req, res) => {
    let page = parseInt(req.query.page) || 1;
    const pageSize = 10;
    const search = req.query.search || '';
    const sortBy = req.query.sortBy || 'id';
    const sortOrder = req.query.sortOrder || 'DESC';

    const filtered = getFilteredUsers(search, sortBy, sortOrder);
    const totalRecords = filtered.length;
    let totalPages = Math.ceil(totalRecords / pageSize) || 1;

    if (page < 1) page = 1;
    if (page > totalPages) page = totalPages;

    const startIndex = (page - 1) * pageSize;
    const listUser = filtered.slice(startIndex, startIndex + pageSize);

    res.render('listUsers', {
        listUser,
        currentPage: page,
        totalPages,
        totalRecords,
        search,
        sortBy,
        sortOrder
    });
});

// Show Add User Form
app.get('/add', (req, res) => {
    res.render('addUser', {
        name: '',
        email: '',
        errorMessage: null
    });
});

// Insert User
app.post('/insert', (req, res) => {
    const { name, email, password } = req.body;

    // Server-side Validation
    let errors = [];
    if (!name || name.trim().length < 2) {
        errors.push("Full Name is required (minimum 2 characters).");
    }
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!email || !emailRegex.test(email.trim())) {
        errors.push("Please enter a valid email address.");
    }
    if (!password || password.length < 6) {
        errors.push("Password must be at least 6 characters long.");
    }

    if (errors.length > 0) {
        return res.render('addUser', {
            name,
            email,
            errorMessage: errors.join(" ")
        });
    }

    // Duplicate Email Check
    const existing = users.find(u => u.email.toLowerCase() === email.trim().toLowerCase());
    if (existing) {
        return res.render('addUser', {
            name,
            email,
            errorMessage: `Email '${email.trim()}' is already registered.`
        });
    }

    // Hash password with BCrypt
    const hashedPassword = bcrypt.hashSync(password, 10);
    const newUser = {
        id: nextId++,
        name: name.trim(),
        email: email.trim(),
        password: hashedPassword,
        created_at: new Date()
    };

    users.push(newUser);

    res.redirect(`/list?flashMessage=${encodeURIComponent(`User '${name.trim()}' created successfully!`)}&flashType=success`);
});

// Show Edit Form
app.get('/edit', (req, res) => {
    const id = parseInt(req.query.id);
    const user = users.find(u => u.id === id);

    if (!user) {
        return res.redirect(`/list?flashMessage=${encodeURIComponent(`User ID #${id} not found.`)}&flashType=warning`);
    }

    res.render('editUser', {
        user,
        errorMessage: null
    });
});

// Update User
app.post('/update', (req, res) => {
    const id = parseInt(req.body.id);
    const { name, email, password } = req.body;

    const userIndex = users.findIndex(u => u.id === id);
    if (userIndex === -1) {
        return res.redirect(`/list?flashMessage=${encodeURIComponent(`User ID #${id} not found.`)}&flashType=danger`);
    }

    // Server-side Validation
    let errors = [];
    if (!name || name.trim().length < 2) {
        errors.push("Full Name is required.");
    }
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!email || !emailRegex.test(email.trim())) {
        errors.push("Please enter a valid email address.");
    }
    if (password && password.trim().length > 0 && password.trim().length < 6) {
        errors.push("New password must be at least 6 characters long if changed.");
    }

    if (errors.length > 0) {
        return res.render('editUser', {
            user: { id, name, email },
            errorMessage: errors.join(" ")
        });
    }

    // Check duplicate email (excluding current user)
    const duplicate = users.find(u => u.id !== id && u.email.toLowerCase() === email.trim().toLowerCase());
    if (duplicate) {
        return res.render('editUser', {
            user: { id, name, email },
            errorMessage: `Email '${email.trim()}' is already used by another account.`
        });
    }

    users[userIndex].name = name.trim();
    users[userIndex].email = email.trim();
    if (password && password.trim().length >= 6) {
        users[userIndex].password = bcrypt.hashSync(password.trim(), 10);
    }

    res.redirect(`/list?flashMessage=${encodeURIComponent('User details updated successfully!')}&flashType=success`);
});

// Delete User
app.post('/delete', (req, res) => {
    const id = parseInt(req.body.id);
    const initialLength = users.length;
    users = users.filter(u => u.id !== id);

    if (users.length < initialLength) {
        res.redirect(`/list?flashMessage=${encodeURIComponent(`User ID #${id} deleted successfully.`)}&flashType=success`);
    } else {
        res.redirect(`/list?flashMessage=${encodeURIComponent(`Could not delete user ID #${id}.`)}&flashType=warning`);
    }
});

// REST API Endpoints
app.get('/api/users', (req, res) => {
    res.json({ total: users.length, users });
});

// Start Server
app.listen(PORT, () => {
    console.log(`User Management System running on http://localhost:${PORT}`);
});
