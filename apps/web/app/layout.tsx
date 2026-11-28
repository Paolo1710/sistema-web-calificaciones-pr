import 'bootstrap/dist/css/bootstrap.min.css';
import './styles.css';
export const metadata = { title: 'Sistema de Gestión de Calificaciones', description: 'Gestión académica de primaria' };
export default function RootLayout({children}:{children:React.ReactNode}) { return <html lang="es"><body>{children}</body></html>; }
