import { useState, useEffect } from 'react';
import { motion } from 'framer-motion';
import { getAdmins, getDepartments } from '../services/mockApi';

export default function Admins() {
    const [admins, setAdmins] = useState([]);
    const [departments, setDepartments] = useState([]);
    const [loading, setLoading] = useState(true);

    const [newName, setNewName] = useState('');
    const [newEmail, setNewEmail] = useState('');
    const [newDept, setNewDept] = useState('');

    useEffect(() => {
        Promise.all([getAdmins(), getDepartments()]).then(([a, d]) => {
            setAdmins(a);
            setDepartments(d);
            setNewDept(d[0] || '');
            setLoading(false);
        });
    }, []);

    const handleAdd = (e) => {
        e.preventDefault();
        if (!newName || !newEmail || !newDept) return;

        const newAdmin = {
            id: `adm_${Date.now()}`,
            name: newName,
            email: newEmail,
            department: newDept,
            role: 'admin'
        };

        setAdmins([...admins, newAdmin]);
        setNewName('');
        setNewEmail('');
    };

    if (loading) return <div>Loading...</div>;

    return (
        <motion.div initial={{ opacity: 0 }} animate={{ opacity: 1 }}>
            <h1 style={{ fontSize: '2rem', fontWeight: 700, marginBottom: '8px' }}>Admin Management</h1>
            <p style={{ color: 'var(--secondary-text)', marginBottom: '32px' }}>Assign admins to manage specific department flows.</p>

            <div className="glass-card" style={{ padding: '24px', marginBottom: '48px' }}>
                <h2 style={{ fontSize: '1.25rem', fontWeight: 600, marginBottom: '24px' }}>Add New Admin</h2>
                <form onSubmit={handleAdd} style={{ display: 'grid', gridTemplateColumns: '1fr 1fr 1fr auto', gap: '16px', alignItems: 'end' }}>
                    <div style={{ display: 'flex', flexDirection: 'column', gap: '8px' }}>
                        <label style={{ fontSize: '0.875rem', fontWeight: 500 }}>Full Name</label>
                        <input value={newName} onChange={(e) => setNewName(e.target.value)} placeholder="Jane Doe" required />
                    </div>
                    <div style={{ display: 'flex', flexDirection: 'column', gap: '8px' }}>
                        <label style={{ fontSize: '0.875rem', fontWeight: 500 }}>Email</label>
                        <input type="email" value={newEmail} onChange={(e) => setNewEmail(e.target.value)} placeholder="jane@college.edu" required />
                    </div>
                    <div style={{ display: 'flex', flexDirection: 'column', gap: '8px' }}>
                        <label style={{ fontSize: '0.875rem', fontWeight: 500 }}>Department</label>
                        <select value={newDept} onChange={(e) => setNewDept(e.target.value)} required>
                            {departments.map(d => <option key={d} value={d}>{d}</option>)}
                        </select>
                    </div>
                    <button type="submit" className="btn-primary" style={{ padding: '10px 24px', height: '42px' }}>Create</button>
                </form>
            </div>

            <div className="glass-card" style={{ overflow: 'hidden' }}>
                <table style={{ width: '100%', borderCollapse: 'collapse', textAlign: 'left' }}>
                    <thead>
                        <tr style={{ background: 'rgba(0,0,0,0.02)', borderBottom: '1px solid var(--border)' }}>
                            <th style={{ padding: '16px 24px', fontWeight: 600 }}>Name</th>
                            <th style={{ padding: '16px 24px', fontWeight: 600 }}>Email</th>
                            <th style={{ padding: '16px 24px', fontWeight: 600 }}>Department Access</th>
                        </tr>
                    </thead>
                    <tbody>
                        {admins.map(a => (
                            <tr key={a.id} style={{ borderBottom: '1px solid var(--border)' }}>
                                <td style={{ padding: '16px 24px', fontWeight: 500 }}>{a.name}</td>
                                <td style={{ padding: '16px 24px', color: 'var(--secondary-text)' }}>{a.email}</td>
                                <td style={{ padding: '16px 24px' }}>
                                    <span style={{ fontSize: '0.85rem', background: 'rgba(0,0,0,0.05)', padding: '4px 12px', borderRadius: '12px', fontWeight: 500 }}>
                                        {a.department}
                                    </span>
                                </td>
                            </tr>
                        ))}
                    </tbody>
                </table>
            </div>
        </motion.div>
    );
}
