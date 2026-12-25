# Download all suggested packages

In `easystats`, we have a 0-dependency policy, which makes our packages
fairly light and fast to install. However, we rely on many many (many)
packages for testing (at least all the packages for functions that we
support) and some specific features. These "soft dependencies" can be
downloaded at once using this function. This will allow you to fully
utilize all of easystats' functionalities without errors.

## Usage

``` r
install_suggested(package = "easystats")

show_suggested(package = "easystats")

show_reverse_dependencies(package = "easystats")
```

## Arguments

- package:

  If `NULL` or `"easystats"` (the default), all suggested packages for
  all 'easystats' packages will be installed. If specific packages are
  specified, only suggested packages for those packages will be
  installed.

## Value

Useful only for its side-effect of installing the needed packages.

## Details

To reduce the dependency load, 'easystats' packages by default will not
download all internally needed packages. It will ask the user to
download them only if they are needed. The current function can help
install all packages a given 'easystats' package might need. For
example, `install_suggested("see")`. `show_suggested()` is a convenient
helper to show the current list of suggested packages for each
'easystats' package.

If package `{pak}` is installed,
[`pak::pkg_install()`](https://pak.r-lib.org/reference/pkg_install.html)
will be used to install packages. Else,
[`utils::install.packages()`](https://rdrr.io/r/utils/install.packages.html)
is used.

## Examples

``` r
# download all suggested packages
if (FALSE) {
  install_suggested("easystats")
}

# listing all reverse dependencies of easystats packages
show_reverse_dependencies()
#> bayestestR
#> ----------
#> apa7, BayesFBHborrow, bayesMeanScale, brmsmargins, clinicalsignificance,
#>   correlation, easystats, eDNAjoint, effectsize, fbst, GCEstim, glmbayes,
#>   LoTTA, modelbased, movedesign, multifear, parameters, pcvr, performance,
#>   psycho, repmod, report, rstanbdp, see, sjPlot, snSMART, SSVS,
#>   statsExpressions, survregVB
#> 
#> correlation
#> -----------
#> apa7, AssumpSure, easystats, ggstatsplot, InterconectaR, multitool,
#>   popstudy, see, statsExpressions, TangledFeatures
#> 
#> datawizard
#> ----------
#> bayestestR, correlation, easystats, effectsize, ggeffects, ggstatsplot,
#>   modelbased, parameters, performance, report, see, sjlabelled, sjmisc,
#>   sjPlot, sjstats, statsExpressions
#> 
#> effectsize
#> ----------
#> apa7, AssumpSure, bruceR, colleyRstats, easystats, markeR, modEvA,
#>   MoPlot, multifear, negligible, psycho, report, see, sjstats, smsets,
#>   statdecideR, statsExpressions, suRface.analytics, visvow, volker
#> 
#> insight
#> -------
#> adrftools, aggreCAT, ale, apa7, BayesMoFo, bayestestR, bregr, bsitar,
#>   candisc, clarify, clinicalsignificance, cogmod, correlation, cv,
#>   datawizard, DImodelsVis, easystats, EcoMetrics, effects, effectsize,
#>   ggDoE, ggeffects, ggstatsplot, glmbayes, kvr2, lavaanExtra,
#>   marginaleffects, modelbased, modelsummary, multiScaleR, MuMIn, mvgam,
#>   ordbetareg, parameters, performance, pminternal, psycho, randomizeR,
#>   regressinator, report, see, SimplyAgree, sjlabelled, sjmisc, sjPlot,
#>   sjstats, statsExpressions, tidygam, tinyVAST, tseffects
#> 
#> modelbased
#> ----------
#> AssumpSure, easystats, see
#> 
#> parameters
#> ----------
#> apa7, clintools, correlation, cvms, DeltaTools, dotwhisker, easystats,
#>   effectsize, EMOTIONS, ggstatsplot, MCM, modelbased, modelsummary,
#>   MoPlot, multitool, peramo, psycho, regport, report, see, sjPlot,
#>   sjstats, statsExpressions, StroupGLMM
#> 
#> performance
#> -----------
#> apa7, AssumpSure, beezdemand, CR2, dotwhisker, easystats, ecoGLMM,
#>   ecoXCorr, effectsize, ggstatsplot, hellometry, MDMA, MLMusingR,
#>   modelsummary, multitool, nhscancerwaits, piecewiseSEM, PLSDAbatch, pubh,
#>   report, scaledescr, SCDA, see, sjPlot, sjstats, statsExpressions,
#>   steppedwedge, SynergyLMM, ZLAvian
#> 
#> report
#> ------
#> easystats, SqueakR
#> 
#> see
#> ---
#> AssumpSure, colleyRstats, easystats, jsmodule
#> 

# listing all soft/weak dependencies of easystats packages
show_suggested()
#> bayestestR
#> ----------
#> BayesFactor, bayesQR, bayesplot, betareg, BH, blavaan, boot,
#>   bridgesampling, brms, collapse, curl, effectsize, emmeans, gamm4,
#>   ggdist, ggplot2, glmmTMB, httr2, KernSmooth, knitr, lavaan, lme4,
#>   lmerTest, logspline, marginaleffects, MASS, mclust, mediation,
#>   modelbased, ordbetareg, parameters, patchwork, performance, posterior,
#>   quadprog, RcppEigen, rmarkdown, rstan, rstanarm, see, testthat,
#>   tinytable, tweedie, withr
#> 
#> correlation
#> -----------
#> BayesFactor, energy, ggplot2, ggraph, gt, Hmisc, knitr, lme4, MASS,
#>   mbend, polycor, poorman, ppcor, psych, rmarkdown, rmcorr, rstanarm, see,
#>   testthat, tidygraph, wdm, WRS2, openxlsx2
#> 
#> datawizard
#> ----------
#> bayestestR, boot, BH, brms, curl, data.table, discovr, dplyr,
#>   effectsize, emmeans, fixest, gamm4, ggplot2, gt, haven, httr, knitr,
#>   lme4, lmerTest, mediation, modelbased, nanoparquet, openssl, parameters,
#>   performance, poorman, psych, readxl, readr, rio, rmarkdown, rstanarm,
#>   see, testthat, tibble, tidyr, tinytable, withr
#> 
#> effectsize
#> ----------
#> correlation, see, afex, BayesFactor, boot, brms, car, emmeans, gt,
#>   knitr, lavaan, lme4, lmerTest, mgcv, parsnip, pwr, rmarkdown, rms,
#>   rstanarm, rstantools, testthat
#> 
#> insight
#> -------
#> AER, afex, aod, ape, bartisan, BayesFactor, bayestestR, bbmle, BSDA,
#>   bdsmatrix, betareg, bife, biglm, BH, blavaan, blme, boot, brms, broom,
#>   car, carData, censReg, cgam, clubSandwich, cobalt, coxme, cplm, crch,
#>   curl, data.table, datawizard, dbarts, did, DirichletReg, effectsize,
#>   emmeans, epiR, earth, estimatr, fable, fabletools, fastglm, feisr,
#>   fixest, Formula, fungible, fwb, gam, gamlss, gamlss.data, gamlss.dist,
#>   gamm4, gbm, gee, geepack, geoR, GLMMadaptive, glmmTMB, glmnet,
#>   glmtoolbox, gmnl, grDevices, gt, h2o, httptest2, httr2, interp, ivreg,
#>   JM, knitr, lavaan, lavaSearch2, lcmm, lfe, lme4, lmerTest, lmtest,
#>   logistf, logitr, marginaleffects, MASS, Matrix, mclogit, mclust,
#>   MCMCglmm, merTools, metadat, metafor, metaplus, mgcv, mhurdle, mice,
#>   mlogit, mmrm, modelbased, multgee, MuMIn, mvtnorm, nestedLogit, nlme,
#>   nnet, nonnest2, ordinal, panelr, parameters, parsnip, pbkrtest,
#>   performance, phylolm, plm, PROreg, pscl, psych, quantreg, Rcpp,
#>   RcppEigen, reformulas, recipes, rmarkdown, rms, robustbase, robustlmm,
#>   rpart, rstan, rstanarm, rstantools, rstpm2, rstudioapi, RWiener, saemix,
#>   sandwich, sdmTMB, segmented, sampleSelection, serp, spaMM, spatialreg,
#>   spdep, speedglm, splines, statmod, survey, survival, svylme, testthat,
#>   tibble, tidymodels, tinytable, TMB, truncreg, tsibble, tune, tweedie,
#>   unmarked, VGAM, WeightIt, withr, workflows
#> 
#> modelbased
#> ----------
#> afex, BH, betareg, boot, bootES, brglm2, brms, broom, car, carData,
#>   coda, collapse, correlation, coxme, curl, dagitty, discovr, easystats,
#>   effectsize, emmeans, Formula, gamm4, gganimate, ggdag, ggplot2, glmmTMB,
#>   grid, httr2, knitr, lme4, lmerTest, logspline, MASS, MatchIt, Matrix,
#>   marginaleffects, mice, mgcv, mvtnorm, nanoparquet, nestedLogit, nnet,
#>   ordinal, performance, patchwork, pbkrtest, poorman, pscl, RcppEigen,
#>   Rdatasets, report, rmarkdown, rstanarm, rtdists, RWiener, sandwich,
#>   scales, see, survival, testthat, tinyplot, tinytable, vdiffr, withr
#> 
#> parameters
#> ----------
#> AER, afex, aod, BayesFactor, BayesFM, bbmle, BSDA, betareg, BH, biglm,
#>   blavaan, blme, boot, brglm2, brms, broom, broom.mixed, cAIC4, car,
#>   carData, cgam, circular, ClassDiscovery, clubSandwich, cluster, cobalt,
#>   coda, correlation, complmrob, coxme, cplm, curl, dbscan, did, discovr,
#>   distributional, domir, drc, DRR, effectsize, EGAnet, emmeans, epiR,
#>   estimatr, factoextra, FactoMineR, faraway, fastICA, fixest, fpc, gam,
#>   gamlss, gamsel, gee, geepack, ggplot2, GLMMadaptive, glmmTMB, glmpca,
#>   glmtoolbox, GPArotation, gt, haven, httr2, Hmisc, ivreg, knitr, lavaan,
#>   lavaan.mi, lcmm, lfe, lm.beta, lme4, lmerTest, lmtest, logistf, logitr,
#>   logspline, lqmm, marginaleffects, modelbased, MASS, Matrix, mclogit,
#>   mclust, MCMCglmm, mediation, merDeriv, merTools, metaBMA, metafor, mfx,
#>   mgcv, mice, mmrm, multcomp, MuMIn, mvtnorm, NbClust, nFactors,
#>   nestedLogit, nlme, nnet, openxlsx, ordinal, panelr, pbkrtest,
#>   PCDimension, performance, plm, PMCMRplus, poorman, posterior, PROreg,
#>   pscl, psych, pvclust, quantreg, randomForest, RcppEigen, rmarkdown, rms,
#>   rstan, rstanarm, sampleSelection, sandwich, see, serp, spaMM, sparsepca,
#>   survey, survival, svylme, testthat, tidyselect, tinyplot, tinytable,
#>   TMB, truncreg, vdiffr, VGAM, WeightIt, withr, WRS2
#> 
#> performance
#> -----------
#> AER, afex, BayesFactor, bayesplot, betareg, BH, bigutilsr, blavaan,
#>   boot, brglm2, brms, car, carData, CompQuadForm, correlation, cplm, curl,
#>   dagitty, dbscan, DHARMa, discovr, effectsize, estimatr, fixest,
#>   flextable, forecast, ftExtra, gamm4, ggdag, glmmTMB, glmx, GPArotation,
#>   graphics, Hmisc, httr2, ICS, ICSOutlier, ISLR, ivreg, lavaan, lavaan.mi,
#>   lme4, lmtest, loo, MASS, Matrix, mclogit, mclust, metadat, metafor,
#>   mgcv, mlogit, modelbased, multimode, nestedLogit, nlme, nnet, nonnest2,
#>   ordinal, parallel, parameters, patchwork, pscl, psych, psychTools,
#>   quantreg, qqplotr, randomForest, RcppEigen, reformulas, rempsyc,
#>   rmarkdown, rstanarm, rstantools, sandwich, see, survey, survival,
#>   testthat, tweedie, VGAM, withr
#> 
#> report
#> ------
#> BayesFactor, brms, collapse, GLMMadaptive, glmmTMB, ivreg, knitr,
#>   lavaan, lme4, loo, nlme, dplyr, Formula, rmarkdown, rstanarm, survival,
#>   modelbased, emmeans, marginaleffects, RcppEigen, BH, testthat
#> 
#> see
#> ---
#> BH, brms, collapse, curl, DHARMa, discovr, emmeans, factoextra, Formula,
#>   ggdag, ggdist, ggraph, ggrepel, ggridges, ggside, glmmTMB, grid, httr2,
#>   lavaan, lme4, logspline, marginaleffects, MASS, mclogit, mclust,
#>   merDeriv, mgcv, metafor, NbClust, nFactors, psych, qqplotr,
#>   randomForest, RcppEigen, rlang, rmarkdown, rstanarm, rtdists, scales,
#>   splines, testthat, tidygraph, vdiffr
#> 
```
