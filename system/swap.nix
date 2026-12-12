{ ... }:

{
  zramSwap.enable = true;
  # boot.zswap.enable = true;
  #
  # swapDevices = [
  #   {
  #     device = "/swapfile";
  #     size = 16 * 1024; # 16 GiB
  #     discardPolicy = "once";
  #   }
  # ];
  #
  # boot.kernel.sysctl = {
  #   "vm.swappiness" = 60;
  #   "vm.page-cluster" = 1;
  # };
}
