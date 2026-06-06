import { useRef } from 'react';
import { useFrame, useLoader } from '@react-three/fiber';
import { TextureLoader, Group, DoubleSide } from 'three';

import img1 from "@/assets/images/img1.jpeg"
import img2 from "@/assets/images/img2.jpeg"
import img3 from "@/assets/images/img3.jpeg"
import img4 from "@/assets/images/img4.jpeg"
import img5 from "@/assets/images/img1.jpeg"
import img6 from "@/assets/images/img2.jpeg"
import img7 from "@/assets/images/img1.jpeg"
import img8 from "@/assets/images/img2.jpeg"

import backImg1 from "@/assets/images/img1.jpeg"
import backImg2 from "@/assets/images/img2.jpeg"
import backImg3 from "@/assets/images/img3.jpeg"
import backImg4 from "@/assets/images/img1.jpeg"

import { useResponsive } from './hooks/useResponsive';

interface Photo {
    position: [number, number, number];
    rotation: [number, number, number];
    scale: number;
    frontTexture: any;
    backTexture: any;
}

export default function EgyptianPhotoWall() {
    const photosRef = useRef<(Group | null)[]>([]);
    const dimensions = useResponsive();

    const frontImageUrls: string[] = [img1, img2, img3, img4, img5, img6, img7, img8];
    const backImageUrls: string[] = [backImg1, backImg2, backImg3, backImg4, backImg1, backImg2, backImg3, backImg4];
    
    const frontTextures = useLoader(TextureLoader, frontImageUrls);
    const backTextures = useLoader(TextureLoader, backImageUrls);

    // Simple circle arrangement around the lanyard
    const photoCount: number = dimensions.isMobile ? 12 : 16;
    const radius: number = dimensions.isMobile ? 3.5 : 4.5;
    const scale: number = dimensions.isMobile ? 0.7 : 0.9;

    const photos: Photo[] = [...Array(photoCount)].map((_, i) => {
        const angle = (i / photoCount) * Math.PI * 2;
        
        return {
            position: [
                Math.cos(angle) * radius,
                0,
                Math.sin(angle) * radius,
            ] as [number, number, number],
            rotation: [
                0,
                angle + Math.PI,
                0,
            ] as [number, number, number],
            scale: scale,
            frontTexture: frontTextures[i % frontTextures.length],
            backTexture: backTextures[i % backTextures.length],
        };
    });

    useFrame(({ clock }) => {
        const time = clock.getElapsedTime();
        photosRef.current.forEach((photo, i) => {
            if (photo) {
                // Gentle floating motion
                photo.position.y = Math.sin(time * 1 + i) * 0.05;
            }
        });
    });

    return (
        <group>
            {photos.map((photo, i) => (
                <group
                    key={i}
                    ref={(el) => (photosRef.current[i] = el)}
                    position={photo.position}
                    rotation={photo.rotation}
                >
                    {/* Gold frame - Double sided */}
                    <mesh castShadow receiveShadow>
                        <boxGeometry args={[2.0 * photo.scale, 2.5 * photo.scale, 0.15]} />
                        <meshStandardMaterial 
                            color="#D4AF37" 
                            metalness={0.8} 
                            roughness={0.3}
                            side={DoubleSide}
                        />
                    </mesh>
                    
                    {/* Inner frame - Double sided */}
                    <mesh position={[0, 0, 0.08]}>
                        <boxGeometry args={[1.8 * photo.scale, 2.3 * photo.scale, 0.1]} />
                        <meshStandardMaterial 
                            color="#B87333" 
                            metalness={0.7} 
                            roughness={0.4}
                            side={DoubleSide}
                        />
                    </mesh>
                    
                    {/* Front photo */}
                    <mesh position={[0, 0, 0.18]}>
                        <planeGeometry args={[1.6 * photo.scale, 2.1 * photo.scale]} />
                        <meshStandardMaterial 
                            map={photo.frontTexture}
                            side={DoubleSide}
                        />
                    </mesh>
                    
                    {/* Back photo (different image) */}
                    <mesh position={[0, 0, -0.18]} rotation={[0, Math.PI, 0]}>
                        <planeGeometry args={[1.6 * photo.scale, 2.1 * photo.scale]} />
                        <meshStandardMaterial 
                            map={photo.backTexture}
                            side={DoubleSide}
                        />
                    </mesh>
                    
                    {/* Glass reflection on front */}
                    <mesh position={[0, 0, 0.19]}>
                        <planeGeometry args={[1.58 * photo.scale, 2.08 * photo.scale]} />
                        <meshStandardMaterial 
                            color="#ffffff" 
                            metalness={0.95} 
                            roughness={0.05}
                            transparent 
                            opacity={0.15}
                            side={DoubleSide}
                        />
                    </mesh>
                    
                    {/* Glass reflection on back */}
                    <mesh position={[0, 0, -0.19]} rotation={[0, Math.PI, 0]}>
                        <planeGeometry args={[1.58 * photo.scale, 2.08 * photo.scale]} />
                        <meshStandardMaterial 
                            color="#ffffff" 
                            metalness={0.95} 
                            roughness={0.05}
                            transparent 
                            opacity={0.15}
                            side={DoubleSide}
                        />
                    </mesh>
                </group>
            ))}
            
            {/* Enhanced lighting for double-sided visibility */}
            <ambientLight intensity={0.6} color="#FFE4B5" />
            
            {/* Front lights */}
            <pointLight position={[0, 3, 3]} intensity={0.7} color="#FFD580" />
            <pointLight position={[3, 2, 0]} intensity={0.5} color="#FFD580" />
            <pointLight position={[-3, 2, 0]} intensity={0.5} color="#FFD580" />
            
            {/* Back lights */}
            <pointLight position={[0, 3, -3]} intensity={0.7} color="#FFD580" />
            <pointLight position={[3, 2, 0]} intensity={0.5} color="#FFD580" />
            <pointLight position={[-3, 2, 0]} intensity={0.5} color="#FFD580" />
            
            {/* Fill light from below */}
            <pointLight position={[0, -2, 0]} intensity={0.3} color="#FFE4B5" />
        </group>
    );
}