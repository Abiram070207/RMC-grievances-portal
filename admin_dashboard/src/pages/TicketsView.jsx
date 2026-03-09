import { useState, useEffect } from 'react';
import { motion } from 'framer-motion';
import { getTickets, getDepartments } from '../services/mockApi';

export default function TicketsView() {
    const [tickets, setTickets] = useState([]);
    const [departments, setDepartments] = useState([]);
    const [selectedDept, setSelectedDept] = useState('All');
    const [loading, setLoading] = useState(true);

    useEffect(() => {
        Promise.all([getTickets(), getDepartments()]).then(([t, d]) => {
            setTickets(t);
            setDepartments(d);
            setLoading(false);
        });
    }, []);

    const filteredTickets = tickets.filter(t => selectedDept === 'All' || t.department === selectedDept);

    if (loading) return <div>Loading tickets...</div>;

    return (
        <motion.div initial={{ opacity: 0 }} animate={{ opacity: 1 }}>
            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '32px' }}>
                <div>
                    <h1 style={{ fontSize: '2rem', fontWeight: 700 }}>Grievance Tickets</h1>
                    <p style={{ color: 'var(--secondary-text)' }}>Global view of all department tickets.</p>
                </div>
                <select
                    value={selectedDept}
                    onChange={(e) => setSelectedDept(e.target.value)}
                    style={{ width: '200px', cursor: 'pointer' }}
                >
                    <option value="All">All Departments</option>
                    {departments.map(d => (
                        <option key={d} value={d}>{d}</option>
                    ))}
                </select>
            </div>

            <div className="glass-card" style={{ overflow: 'hidden' }}>
                <table style={{ width: '100%', borderCollapse: 'collapse', textAlign: 'left' }}>
                    <thead>
                        <tr style={{ background: 'rgba(0,0,0,0.02)', borderBottom: '1px solid var(--border)' }}>
                            <th style={{ padding: '16px 24px', fontWeight: 600 }}>ID</th>
                            <th style={{ padding: '16px 24px', fontWeight: 600 }}>Title</th>
                            <th style={{ padding: '16px 24px', fontWeight: 600 }}>Department</th>
                            <th style={{ padding: '16px 24px', fontWeight: 600 }}>Status</th>
                            <th style={{ padding: '16px 24px', fontWeight: 600 }}>Student ID</th>
                        </tr>
                    </thead>
                    <tbody>
                        {filteredTickets.map(t => (
                            <tr key={t.id} style={{ borderBottom: '1px solid var(--border)' }}>
                                <td style={{ padding: '16px 24px', color: 'var(--secondary-text)', fontSize: '0.9rem' }}>{t.id}</td>
                                <td style={{ padding: '16px 24px', fontWeight: 500 }}>{t.title}</td>
                                <td style={{ padding: '16px 24px' }}>{t.department}</td>
                                <td style={{ padding: '16px 24px' }}>
                                    <span className={`status-badge status-${t.status}`}>
                                        {t.status === 'pending' ? 'Pending' :
                                            t.status === 'underVerification' ? 'Under Verification' :
                                                t.status === 'inProgress' ? 'Work in Progress' : 'Completed'}
                                    </span>
                                </td>
                                <td style={{ padding: '16px 24px', color: 'var(--secondary-text)' }}>{t.studentId}</td>
                            </tr>
                        ))}
                        {filteredTickets.length === 0 && (
                            <tr>
                                <td colSpan="5" style={{ padding: '32px', textAlign: 'center', color: 'var(--secondary-text)' }}>No tickets found for this department.</td>
                            </tr>
                        )}
                    </tbody>
                </table>
            </div>
        </motion.div>
    );
}
