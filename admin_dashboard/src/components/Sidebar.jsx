import { Link, useLocation } from 'react-router-dom';
import { Home, LayoutGrid, Users, Settings, LogOut } from 'lucide-react';

export default function Sidebar() {
    const location = useLocation();

    const links = [
        { to: '/', label: 'Overview', icon: <Home size={20} /> },
        { to: '/tickets', label: 'Tickets', icon: <LayoutGrid size={20} /> },
        { to: '/departments', label: 'Departments', icon: <Users size={20} /> },
        { to: '/admins', label: 'Admins', icon: <Settings size={20} /> },
    ];

    return (
        <aside className="glass" style={{ width: '250px', height: '100vh', display: 'flex', flexDirection: 'column', position: 'fixed', left: 0, top: 0 }}>
            <div style={{ padding: '24px' }}>
                <h2 style={{ fontSize: '1.25rem', fontWeight: 700, display: 'flex', alignItems: 'center', gap: '8px' }}>
                    <div style={{ width: 24, height: 24, background: 'var(--accent)', borderRadius: 6 }}></div>
                    Super Admin OS
                </h2>
            </div>

            <nav style={{ flex: 1, padding: '0 16px', display: 'flex', flexDirection: 'column', gap: '8px' }}>
                {links.map(link => {
                    const isActive = location.pathname === link.to;
                    return (
                        <Link
                            key={link.to}
                            to={link.to}
                            style={{
                                display: 'flex',
                                alignItems: 'center',
                                gap: '12px',
                                padding: '12px 16px',
                                borderRadius: '8px',
                                textDecoration: 'none',
                                color: isActive ? 'var(--accent)' : 'var(--secondary-text)',
                                background: isActive ? 'rgba(59, 130, 246, 0.1)' : 'transparent',
                                fontWeight: isActive ? 600 : 500,
                                transition: 'all 0.2s',
                            }}
                        >
                            {link.icon}
                            {link.label}
                        </Link>
                    );
                })}
            </nav>

            <div style={{ padding: '24px' }}>
                <Link
                    to="/login"
                    style={{
                        display: 'flex',
                        alignItems: 'center',
                        gap: '12px',
                        padding: '12px 16px',
                        borderRadius: '8px',
                        textDecoration: 'none',
                        color: 'var(--secondary-text)',
                        fontWeight: 500,
                        transition: 'all 0.2s',
                    }}
                >
                    <LogOut size={20} />
                    Sign out
                </Link>
            </div>
        </aside>
    );
}
