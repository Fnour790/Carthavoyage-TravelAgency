import LoadingScreen from "@/components/realod";
import Lanyard from "@/components/ui/Lanyard";
import { useEffect, useState } from "react";

function Reveal() {
  const [isLoading, setIsLoading] = useState<boolean>(true);
  const [loadingProgress, setLoadingProgress] = useState<number>(0);
  useEffect(() => {
    let progress = 0;
    const interval = setInterval(() => {
      progress += Math.random() * 10;
      if (progress >= 100) {
        progress = 100;
        clearInterval(interval);
      }
      setLoadingProgress(Math.min(progress, 100));
    }, 200);

    return () => clearInterval(interval);
  }, []);
  useEffect(() => {
    const checkLoaded = setInterval(() => {
      if (loadingProgress >= 100) {
        setIsLoading(false);
        clearInterval(checkLoaded);
      }
    }, 100);

    return () => clearInterval(checkLoaded);
  }, [loadingProgress]);
  return (
    <div className="w-full h-screen overflow-hidden">
      {isLoading && <LoadingScreen progress={loadingProgress} />}
      <Lanyard />
    </div>
  )
}

export default Reveal