{ inputs, ... }:
{
  null = (import ./null { inherit inputs; }).null;
  zero = (import ./zero { inherit inputs; }).zero;
}
