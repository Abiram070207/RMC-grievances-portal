import { useState, useEffect } from 'react';
import { motion } from 'framer-motion';
import { getTickets, getAdmins, getDepartments } from '../services/mockApi';

export default function Dashboard() {
    const [stats, setStats] = useState({ total: 0, pending: 0, verified: 0, progress: 0, completed: 0 });
    const [counts, setCounts] = useState({ admins: 0, depts: 0 });
    const [loading, setLoading] = useState(true);

    useEffect(() => {
        Promise.all([getTickets(), getAdmins(), getDepartments()]).then(([tickets, admins, depts]) => {
            let pen = 0, ver = 0, prog = 0, comp = 0;
            tickets.forEach(t => {
                if (t.status === 'pending') pen++;
                if (t.status === 'underVerification') ver++;
                if (t.status === 'inProgress') prog++;
                if (t.status === 'completed') comp++;
            });
            setStats({ total: tickets.length, pending: pen, verified: ver, progress: prog, completed: comp });
            setCounts({ admins: admins.length, depts: depts.length });
            setLoading(false);
        });
    }, []);

    if (loading) return <div style={{ display: 'flex', justifyContent: 'center', padding: '64px' }}>Loading...</div>;

    return (
        <motion.div initial={{ opacity: 0 }} animate={{ opacity: 1 }}>
            <h1 style={{ fontSize: '2rem', fontWeight: 700, marginBottom: '8px' }}>Super Admin Overview</h1>
            <p style={{ color: 'var(--secondary-text)', marginBottom: '32px' }}>Here's what's happening across the super admin portal.</p>

            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(240px, 1fr))', gap: '24px', marginBottom: '48px' }}>
                <StatCard title="Total Tickets" value={stats.total} />
                <StatCard title="Total Departments" value={counts.depts} />
                <StatCard title="Active Admins" value={counts.admins} />
            </div>

            <h2 style={{ fontSize: '1.25rem', fontWeight: 600, marginBottom: '24px' }}>Ticket Status Breakdown</h2>
            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(200px, 1fr))', gap: '24px' }}>
                <StatCard title="Pending Review" value={stats.pending} color="var(--status-pending)" />
                <StatCard title="Under Verification" value={stats.verified} color="var(--status-verification)" />
                <StatCard title="Work in Progress" value={stats.progress} color="var(--status-progress)" />
                <StatCard title="Completed" value={stats.completed} color="var(--status-completed)" />
            </div>
        </motion.div>
    );
}

function StatCard({ title, value, color }) {
    return (
        <div className="glass-card" style={{ padding: '24px' }}>
            <p style={{ color: 'var(--secondary-text)', fontSize: '0.875rem', fontWeight: 500, marginBottom: '8px' }}>{title}</p>
            <h3 style={{ fontSize: '2.5rem', fontWeight: 700, color: color || 'var(--primary)' }}>{value}</h3>
        </div>
    );
}
