import { useState, useEffect } from 'react';
import { motion } from 'framer-motion';
import { getDepartments } from '../services/mockApi';

export default function Departments() {
    const [departments, setDepartments] = useState([]);
    const [newDept, setNewDept] = useState('');
    const [loading, setLoading] = useState(true);

    useEffect(() => {
        getDepartments().then(d => {
            setDepartments(d);
            setLoading(false);
        });
    }, []);

    const handleAdd = (e) => {
        e.preventDefault();
        if (!newDept.trim() || departments.includes(newDept)) return;
        setDepartments([...departments, newDept]);
        setNewDept('');
    };

    if (loading) return <div>Loading...</div>;

    return (
        <motion.div initial={{ opacity: 0 }} animate={{ opacity: 1 }}>
            <h1 style={{ fontSize: '2rem', fontWeight: 700, marginBottom: '8px' }}>Departments Management</h1>
            <p style={{ color: 'var(--secondary-text)', marginBottom: '32px' }}>Create and monitor college departments.</p>

            <form onSubmit={handleAdd} style={{ display: 'flex', gap: '16px', marginBottom: '32px' }}>
                <input
                    placeholder="New Department Name"
                    value={newDept}
                    onChange={(e) => setNewDept(e.target.value)}
                    style={{ width: '300px' }}
                />
                <button type="submit" className="btn-primary">Add Department</button>
            </form>

            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(280px, 1fr))', gap: '24px' }}>
                {departments.map(d => (
                    <div key={d} className="glass-card" style={{ padding: '24px', display: 'flex', alignItems: 'center', justifyContent: 'space-between' }}>
                        <span style={{ fontWeight: 600 }}>{d}</span>
                        <span style={{ fontSize: '0.8rem', color: 'var(--status-verification)', background: 'var(--status-verification-bg)', padding: '4px 8px', borderRadius: '4px' }}>Active</span>
                    </div>
                ))}
            </div>
        </motion.div>
    );
}
