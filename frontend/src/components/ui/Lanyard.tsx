import { Canvas } from '@react-three/fiber';
import { useGLTF, OrbitControls } from '@react-three/drei';
import { useEffect, useState } from 'react';
import { useResponsive } from '../hooks/useResponsive';
import EgyptianPhotoWall from '../EgyptianPhotoWall';

export default function Lanyard() {
  const { scene } = useGLTF('/test.glb');
  const dimensions = useResponsive();
  const [cameraPosition, setCameraPosition] = useState<[number, number, number]>([0, 2, 8]);
  const [modelScale, setModelScale] = useState<number>(5);
  const clonedScene = scene.clone();

  // Responsive adjustments
  useEffect(() => {
    if (dimensions.isMobile) {
      setCameraPosition([0, 1.5, 10]);
      setModelScale(4);
    } else if (dimensions.isTablet) {
      setCameraPosition([0, 1.8, 9]);
      setModelScale(4.5);
    } else {
      setCameraPosition([0, 2, 8]);
      setModelScale(5);
    }
  }, [dimensions]);

  return (
    <div style={{
      width: '100vw',
      height: '100vh',
      position: 'relative',
      overflow: 'hidden',
    }}>
      <Canvas
        style={{
          width: '100%',
          height: '100%',
          background: 'linear-gradient( 135deg, rgba(0, 0, 0, 1) 0%, rgba(10, 10, 10, 1) 50%, rgba(20, 20, 20, 1) 100% );  ',
          touchAction: dimensions.isMobile ? 'none' : ('auto' as const),
        }}
        camera={{
          position: cameraPosition,
          fov: dimensions.isMobile ? 60 : 50
        }}
        shadows
        gl={{
          powerPreference: "high-performance",
          antialias: !dimensions.isMobile,
        }}
      >
        {/* Simple lighting */}
        <ambientLight intensity={0.6} color="#FFE4B5" />
        <directionalLight
          position={[5, 5, 5]}
          intensity={1.2}
          color="#FFF3D1"
          castShadow
        />
        <directionalLight
          position={[-5, 3, 5]}
          intensity={0.5}
          color="#ffffff"
        />
        <pointLight position={[0, 2, 3]} intensity={0.5} color="#FFD580" />

        {/* Photos in a circle around the lanyard */}
        <EgyptianPhotoWall />

        {/* Center lanyard with badge */}
        <group position={[0, dimensions.isMobile ? 0.2 : 0, 0]}>
          <primitive
            object={clonedScene}
            scale={modelScale}
            rotation={[0, Math.PI / 4, 0]}
          />
        </group>

        {/* Controls */}
        <OrbitControls
          enableZoom={!dimensions.isMobile}
          enablePan={!dimensions.isMobile}
          enableRotate={true}
          maxPolarAngle={Math.PI / 2.2}
          minDistance={dimensions.isMobile ? 5 : 4}
          maxDistance={dimensions.isMobile ? 10 : 12}
          autoRotate={true}
          autoRotateSpeed={dimensions.isMobile ? 0.3 : 0.5}
          rotateSpeed={dimensions.isMobile ? 0.5 : 1}
        />
      </Canvas>

      {/* Instruction overlay */}
      <div style={{
        position: 'absolute',
        bottom: 20,
        left: '50%',
        transform: 'translateX(-50%)',
        color: '#ffffff',
        fontSize: dimensions.isMobile ? '12px' : '14px',
        fontFamily: 'Arial, sans-serif',
        textShadow: '2px 2px 4px rgba(0,0,0,0.5)',
        pointerEvents: 'none',
        zIndex: 10,
      }}>
        {dimensions.isMobile ? '👆 Drag to explore' : '🖱️ Drag to explore'}
      </div>
    </div>
  );
}