# NVIDIA driver and hardware configuration
{ pkgs, ... }:
{
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.open = false;
  hardware.nvidia.package = pkgs.nvidia_cachyos // {
    # nvidia-uvm.ko is linked via kbuild's multi-object path, whose
    # link-time objtool (ORC unwind) run embeds an absolute reference
    # to the cachyos kernel's dev output, tripping nixpkgs' allowedReferences
    # check on nvidia kernel modules. kernel.dev stays alive as a build
    # input of the running kernel, so relaxing the check here is safe.
    mod = pkgs.nvidia_cachyos.mod.overrideAttrs (_: { allowedReferences = null; });
  };
  hardware.nvidia.prime = {
    sync.enable = true;
    nvidiaBusId = "PCI:1@0:0:0";
    amdgpuBusId = "PCI:5@0:0:0";
  };

  hardware.nvidia.modesetting.enable = true;

  environment.etc."nvidia/nvidia-application-profiles-rc.d/50-limit-free-buffer-pool-in-wayland-compositors.json".text =
    builtins.toJSON {
      rules = [{
        pattern.feature = "procname";
        pattern.matches = "niri";
        profile = "Limit Free Buffer Pool On Wayland Compositors";
      }];
      profiles = [{
        name = "Limit Free Buffer Pool On Wayland Compositors";
        settings = [{ key = "GLVidHeapReuseRatio"; value = 0; }];
      }];
    };

  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "nvidia";
    NVD_BACKEND = "direct";
    MOZ_DISABLE_RDD_SANDBOX = "1";
  };
}
