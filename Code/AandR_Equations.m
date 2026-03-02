function F=AandR_Equations(RA, F_up_toa,F_down_sfc,S,X)

    R=RA(:,1,:); A=RA(:,2,:);
    F=[S.*R+S.*X.*(((1-R-A).^2)./(1-X.*R))-F_up_toa; S.*(1-R-A)./(1-X.*R)-F_down_sfc];

end