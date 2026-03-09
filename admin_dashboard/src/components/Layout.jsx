import { Outlet, Navigate, useLocation } from 'react-router-dom';
import Sidebar from './Sidebar';

export default function Layout() {
    const location = useLocation();
    const isAuthenticated = true; // Mocked auth state

    if (!isAuthenticated && location.pathname !== '/login') {
        return <Navigate to="/login" replace />;
    }

    if (location.pathname === '/login') {
        return <Outlet />;
    }

    return (
        <div style={{ display: 'flex', minHeight: '100vh', background: 'var(--background)' }}>
            <Sidebar />
            <main style={{ marginLeft: '250px', flex: 1, padding: '32px 48px' }}>
                <header style={{ marginBottom: '32px', display: 'flex', justifyContent: 'flex-end', alignItems: 'center' }}>
                    <div style={{ display: 'flex', alignItems: 'center', gap: '12px', padding: '8px 16px', borderRadius: '50px', background: 'var(--card)', border: '1px solid var(--border)' }}>
                        <span style={{ fontWeight: 600, fontSize: '0.9rem' }}>Super Admin</span>
                        <div style={{ width: 32, height: 32, borderRadius: '50%', background: 'var(--accent)', color: 'white', display: 'flex', alignItems: 'center', justifyContent: 'center', fontWeight: 'bold' }}>S</div>
                    </div>
                </header>
                <Outlet />
            </main>
        </div>
    );
}
