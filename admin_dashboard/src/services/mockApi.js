export const departments = [
    'IT',
    'Facilities',
    'Academics',
    'Hostel',
    'Administration'
];

export const mockTickets = [
    {
        id: 'g_1',
        title: 'WiFi Down in Library',
        description: 'The WiFi on the 3rd floor is not working properly.',
        department: 'IT',
        status: 'pending', // pending, underVerification, inProgress, completed
        createdAt: new Date(Date.now() - 86400000).toISOString(),
        studentId: 'STU-1021',
    },
    {
        id: 'g_2',
        title: 'Hostel Water Issue',
        description: 'No hot water in Block A.',
        department: 'Facilities',
        status: 'inProgress',
        createdAt: new Date(Date.now() - 172800000).toISOString(),
        verifiedAt: new Date(Date.now() - 86400000).toISOString(),
        inProgressAt: new Date(Date.now() - 43200000).toISOString(),
        studentId: 'STU-3490',
    },
    {
        id: 'g_3',
        title: 'Projector broken in CS-Lab',
        description: 'The projector bulb seems to have burnt out.',
        department: 'Academics',
        status: 'underVerification',
        createdAt: new Date(Date.now() - 7200000).toISOString(),
        studentId: 'STU-9801',
    },
    {
        id: 'g_4',
        title: 'Library AC not working',
        description: 'AC is blowing warm air.',
        department: 'Facilities',
        status: 'completed',
        createdAt: new Date(Date.now() - 259200000).toISOString(),
        completedAt: new Date(Date.now() - 3600000).toISOString(),
        studentId: 'STU-1021',
    }
];

export const mockAdmins = [
    { id: 'adm_1', name: 'John Doe', department: 'IT', email: 'john.it@college.edu', role: 'admin' },
    { id: 'adm_2', name: 'Jane Smith', department: 'Facilities', email: 'jane.fac@college.edu', role: 'admin' },
];

export const getTickets = async () => {
    return new Promise((resolve) => setTimeout(() => resolve([...mockTickets]), 500));
};

export const getTicketsByDepartment = async (department) => {
    return new Promise((resolve) => {
        setTimeout(() => resolve(mockTickets.filter(t => t.department === department)), 500);
    });
};

export const getAdmins = async () => {
    return new Promise((resolve) => setTimeout(() => resolve([...mockAdmins]), 500));
};

export const getDepartments = async () => {
    return new Promise((resolve) => setTimeout(() => resolve([...departments]), 200));
};
