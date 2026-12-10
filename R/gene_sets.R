# Reference gene sets used for module scores, dot plots and heatmaps.

# ---- Brain macrophage signatures ----

microglia_genes <- c("P2ry12", "Tmem119", "Sall1", "Siglech", "Hexb",
                     "Fcrls", "Gpr34", "Cx3cr1", "Axl", "Crybb1", "Ccl4")

bam_genes <- c("Pf4", "F13a1", "Cd163", "Flt1", "Lyve1", "Mrc1")

yam_genes <- c("Spp1", "Gpnmb", "Lgals3", "Cst7", "Trem2", "Fabp5", "Apoe")

# Silvin et al. 2022: genes shared by DAM and YAM
silvin_dam_yam_overlap <- c("Dkk2", "Gpnmb", "Igf1", "Itgax", "Spp1", "Mamdc2", "Fabp2", "Gm1673")

# Hammond et al. 2019: YAM / axon tract-associated microglia (ATM) signature
hammond_yam_atm <- c(
  "Spp1", "Gpnmb", "Igf1", "Lgals3", "Cd9", "Fabp5", "Lpl", "Syngr1", "Pld3", "Ctsl",
  "Lgals1", "Lilrb4a", "Ccl9", "Anxa5", "Gm1673", "Csf1", "Cd63", "Gm10116", "Anxa2",
  "Apoe", "Lag3", "Ctsb", "S100a1", "Ccl6", "Fabp3", "Lyz2", "Gpx3", "Plin2", "Cstb",
  "Plaur", "Folr2", "Aplp2", "Ftl1", "Vat1", "Gng12", "Mif", "Pkm", "Hpse", "Fam20c",
  "Ldha", "Atp6v0d2", "Tmem106a", "Gpr137b", "Apoc1", "Tpi1", "Ctsz", "Lamp1", "Ccl3",
  "Ifitm2", "Sepw1", "Slpi", "Adssl1", "Cd68", "Aig1", "Ybx1", "Dpp7", "Slc16a3", "Ctsa",
  "Bnip3", "Npc2", "Pgk1", "Sepp1", "Timp2", "Sh3bgrl", "Eno1b", "Itgax", "Crip1",
  "Creg1", "Psmb6", "Gatm", "Aprt", "X0610012G03Rik", "Uap1l1", "Gnas", "Chchd10", "Ank",
  "Plek", "Uba52", "Npl", "Ctsd", "Atp1a1", "Eno1", "Dab2", "Ramp1", "Clta", "Wbp5",
  "Gpi1", "Cyba", "Vps29", "Edem1", "Emp3", "Cd28", "C3ar1", "Gusb", "Dtnbp1", "Glmp",
  "Spcs2", "Fabp3.ps1", "Gabarap", "Bri3", "Akr1a1", "Alas1", "Lmo2", "Degs1"
)

# Subset of the Hammond list shown in the signature dot plot
hammond_yam_atm_selected <- c("Spp1", "Gpnmb", "Igf1", "Lgals3", "Cd9", "Fabp5", "Lpl",
                              "Csf1", "Cd63", "Apoe", "Lag3", "Ctsb", "Lyz2", "Atp6v0d2",
                              "Lamp1", "Ccl3", "Cd68", "Dpp7", "Ctsa", "Ctsd", "Dab2", "C3ar1")

hammond_dam_atm_yam_overlap <- c("Itgax", "Fam20c", "Csf1", "Ank", "Igf1", "Dpp7",
                                 "Ramp1", "Aplp2", "Cd9", "Gusb", "Pld3", "Syngr1")

hammond_unique_dam <- c(
  "5430435G22Rik", "Clec7a", "Baiap2l2", "Cox6a2", "Psat1", "Capg", "Lgi2", "Nceh1",
  "Fxyd5", "Apbb2", "Ifi27l2b", "Cd63-ps", "Cadm1", "Sulf2", "Kcnj2", "Myo1e", "Scpep1",
  "Rps24-ps3", "Cd34", "Slamf9", "Crlf2", "AL928935.1", "Bcl2a1b", "Gm6030", "Cd74",
  "Serpine2", "Gm16247", "Echs1", "Gm7331", "Gm7363", "Gm5239", "Rpl36a-ps1", "Scd2",
  "Gm5805", "Gm10136", "Gm9493", "Gm15772", "Gm10186", "Tyrobp", "Mir682", "Naglu",
  "Gm13192", "Mt1", "Gm10443", "Ssr4", "Gm13826", "Atp6v0c", "Gm10279", "Gm5963",
  "Gm5244", "Hif1a"
)

# ---- Peritoneal / recruited references ----

lpm_genes <- c("Gata6", "Timd4", "Mertk", "Klf2", "Cd93", "Vsig4", "Marco", "Cd1c", "Selp")

spm_genes <- c("Cd226", "Irf4", "Il1b", "Tnf", "H2-Ab1", "Ccr2", "Lyve1", "Mrc1", "Csf1r")

monocyte_genes <- c("Cd14", "Lyz2", "Fcn1", "S100a8", "S100a9", "Ly6c2", "Plac8", "Fcgr1")

# ---- Published ChP macrophage subsets (Du et al.; Van Hove et al.) ----
# Epiplexus-like first, stromal-like second

choroid_ref_sets <- list(
  Du_CD9_epiplexus_like = c("Cd9", "Trem2", "Ctsd", "Hexb", "Tgfbr1", "Tmem119", "Selplg",
                            "Siglech", "P2ry12", "Apoe", "Cst7", "Lpl", "Clec7a", "Cd63"),
  VanHove_CP_epi_BAM    = c("Cst7", "Gm1673", "St8sia6", "Icam1", "Lpl", "Clec7a", "Psat1", "Cd63"),
  Du_CD163_stromal_like = c("Cd163", "F13a1", "Mrc1", "Ms4a7", "Apoe"),
  VanHove_CP_BAM        = c("Ccnd2", "Lilra5", "Ttr", "Enpp2", "Col14a1")
)

choroid_ref_labels <- c(
  Du_CD9_epiplexus_like = "Du CD9 epiplexus-like",
  VanHove_CP_epi_BAM    = "Van Hove CP-epi-BAM",
  Du_CD163_stromal_like = "Du CD163 stromal-like",
  VanHove_CP_BAM        = "Van Hove CP-BAM"
)
