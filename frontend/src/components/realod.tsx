import { useResponsive } from "./hooks/useResponsive";

interface LoadingScreenProps {
  progress: number;
}

export default function LoadingScreen({ progress }: LoadingScreenProps) {
  const dimensions = useResponsive();
  return (
    <div style={{
      position: 'fixed',
      top: 0,
      left: 0,
      width: '100vw',
      height: '100vh',
      background: 'linear-gradient( 135deg, rgba(0, 0, 0, 1) 0%, rgba(10, 10, 10, 1) 50%, rgba(20, 20, 20, 1) 100% );  ',
      display: 'flex',
      flexDirection: 'column',
      justifyContent: 'center',
      alignItems: 'center',
      zIndex: 1000,
    }}>
      {/* Ankh/Egyptian symbol */}
      <div style={{
        width: dimensions.isMobile ? '60px' : '80px',
        height: dimensions.isMobile ? '60px' : '80px',
        border: '3px solid #ffffff',
        borderTop: '3px solid transparent',
        borderRadius: '50%',
        animation: 'spin 1s linear infinite',
        marginBottom: '30px',
        boxShadow: '0 0 20px rgba(218, 165, 32, 0.3)',
      }} />

      {/* Progress bar */}
      <div style={{
        width: dimensions.isMobile ? '200px' : '300px',
        height: '4px',
        background: 'rgba(218, 165, 32, 0.2)',
        borderRadius: '4px',
        overflow: 'hidden',
        marginBottom: '15px',
      }}>
        <div style={{
          width: `${progress}%`,
          height: '100%',
          background: 'linear-gradient(90deg, #ffffff, #ffffff)',
          borderRadius: '4px',
          transition: 'width 0.3s ease',
        }} />
      </div>

      {/* Loading text */}
      <div style={{
        color: '#ffffff',
        fontSize: dimensions.isMobile ? '14px' : '16px',
        textTransform: 'uppercase',
        letterSpacing: '2px',
        textShadow: '2px 2px 4px rgba(0,0,0,0.5)',
      }}>
        {progress < 100 ? `Loading... ${Math.round(progress)}%` : 'Entering...'}
      </div>

      {/* Hieroglyphic decoration */}
      <div style={{
        marginTop: '40px',
        color: '#ffffff',
        opacity: 0.3,
        fontSize: dimensions.isMobile ? '20px' : '24px',
        display: 'flex',
        gap: '10px',
      }}>
      </div>

      <style>
        {`
          @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
          }
        `}
      </style>
    </div>
  );
}