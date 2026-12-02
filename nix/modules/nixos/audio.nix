{ pkgs, ... }:
{
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  environment.sessionVariables.ALSOFT_DRIVERS = "pulse";

  environment.systemPackages = with pkgs; [
    pulseaudio     # only for the `pactl` tool (PulseAudio itself stays off)
    pavucontrol    # GUI volume/output control
  ];
}
