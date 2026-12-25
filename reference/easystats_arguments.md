# List all arguments used in easystats packages

This function returns a list with all arguments that are used across all
easystats packages

## Usage

``` r
easystats_arguments(
  packages = "all",
  argument = NULL,
  method = NULL,
  flatten = FALSE
)
```

## Arguments

- packages:

  String, name of the easystats-package, or `"all"` to include all
  packages.

- argument:

  String, name of an argument to search for. If provided, all methods
  that contain this argument are returned. `argument` and `method` can
  be combined.

- method:

  String, name of a method to search for. If provided, all arguments for
  this method (for all classes that are supported) are returned.
  `argument` and `method` can be combined.

- flatten:

  If `TRUE`, returns only one element and each argument only once.

## Value

A named list with argument names used in the different packages.

## Examples

``` r
# \dontrun{
easystats_arguments()
#> $bayestestR
#>  [1] "BF"              "as_p"            "bf_prior"        "bw"             
#>  [5] "by"              "caption"         "centrality"      "ci"             
#>  [9] "ci_method"       "ci_string"       "complement"      "component"      
#> [13] "cp"              "denominator"     "diagnostic"      "digits"         
#> [17] "direction"       "dispersion"      "effects"         "exact"          
#> [21] "extend"          "extend_scale"    "format"          "hypothesis"     
#> [25] "index"           "iterations"      "keep_iterations" "log"            
#> [29] "magnitude"       "match_models"    "mediator"        "method"         
#> [33] "missing"         "model"           "models"          "n"              
#> [37] "n_obs"           "newdata"         "null"            "object"         
#> [41] "parameters"      "pd"              "posterior"       "precision"      
#> [45] "prior"           "prior_odds"      "priors"          "range"          
#> [49] "reference"       "remove_na"       "response"        "rope_ci"        
#> [53] "rope_range"      "rvar_col"        "scale_multiply"  "select"         
#> [57] "show_names"      "simulate_priors" "stack"           "subset"         
#> [61] "subtitles"       "summary"         "test"            "threshold"      
#> [65] "treatment"       "use_iterations"  "verbose"         "which"          
#> [69] "x"              
#> 
#> $correlation
#>  [1] "bf_exact"             "cols"                 "cor"                 
#>  [4] "data"                 "diag"                 "digits"              
#>  [7] "distance"             "format"               "hclust_method"       
#> [10] "include_significance" "labs"                 "method"              
#> [13] "object"               "p_digits"             "pcor"                
#> [16] "point"                "redundant"            "scale"               
#> [19] "scale_fill"           "show_data"            "show_legend"         
#> [22] "show_text"            "smooth"               "stars"               
#> [25] "target"               "text"                 "tile"                
#> [28] "tol"                  "type"                 "verbose"             
#> [31] "x"                    "zap_small"           
#> 
#> $datawizard
#>   [1] ".at"               ".if"               ".modify"          
#>   [4] "add"               "add_total"         "append"           
#>   [7] "as_data_frame"     "big_mark"          "breaks"           
#>  [10] "by"                "call"              "center"           
#>  [13] "centrality"        "ci"                "ci_brackets"      
#>  [16] "ci_width"          "cluster"           "collapse"         
#>  [19] "data"              "default"           "digits"           
#>  [22] "dispersion"        "drop_levels"       "dummy_factors"    
#>  [25] "exclude"           "extract"           "font_size"        
#>  [28] "force"             "format"            "id"               
#>  [31] "ignore_case"       "include_bounds"    "include_factors"  
#>  [34] "include_response"  "include_total_row" "indices"          
#>  [37] "iqr"               "iterations"        "join"             
#>  [40] "keep"              "labels"            "labels_to_levels" 
#>  [43] "lag"               "line_padding"      "lowest"           
#>  [46] "method"            "metrics"           "min_n"            
#>  [49] "min_prop"          "mu"                "multiply"         
#>  [52] "n"                 "n_groups"          "na"               
#>  [55] "name"              "object"            "optional"         
#>  [58] "other"             "pool"              "preserve_levels"  
#>  [61] "preserve_na"       "proportions"       "quartiles"        
#>  [64] "range"             "recode"            "reference"        
#>  [67] "regex"             "remove_na"         "replace_char"     
#>  [70] "replace_fac"       "replace_num"       "replacement"      
#>  [73] "robust"            "row.names"         "row_color"        
#>  [76] "safe"              "scale"             "select"           
#>  [79] "sep"               "sigma"             "sign"             
#>  [82] "simplify"          "split"             "stringsAsFactors" 
#>  [85] "suffix"            "test"              "threshold"        
#>  [88] "to"                "trim"              "two_sd"           
#>  [91] "type"              "values"            "var"              
#>  [94] "variable"          "verbose"           "weights"          
#>  [97] "width"             "x"                 "y"                
#> [100] "zeros"            
#> 
#> $easystats
#> [1] "format" "object" "x"     
#> 
#> $effectsize
#>  [1] "OR"          "RR"          "alternative" "append_CLES" "ci"         
#>  [6] "d"           "digits"      "draws"       "drop"        "generalized"
#> [11] "log"         "model"       "name"        "output"      "p0"         
#> [16] "partial"     "range"       "rb"          "rule"        "rules"      
#> [21] "ss_function" "test"        "transform"   "type"        "use_symbols"
#> [26] "verbose"     "x"          
#> 
#> $insight
#>   [1] "CI_high"             "CI_low"              "REML"               
#>   [4] "abbreviate"          "adjust"              "allow.new.levels"   
#>   [7] "approximation"       "as_percent"          "as_proportion"      
#>  [10] "as_term_labels"      "big_mark"            "brackets"           
#>  [13] "by"                  "centrality"          "character_only"     
#>  [16] "check_response"      "ci"                  "ci_method"          
#>  [19] "ci_string"           "ci_type"             "cluster.rand"       
#>  [22] "cluster_size"        "column"              "column_index"       
#>  [25] "combine"             "complete"            "component"          
#>  [28] "data"                "decimal_point"       "dichotomies"        
#>  [31] "digits"              "disaggregate"        "dispersion_method"  
#>  [34] "effects"             "estimator"           "factors"            
#>  [37] "family"              "flatten"             "format"             
#>  [40] "group"               "ignore_estimate"     "include_all"        
#>  [43] "include_call"        "include_data"        "include_formula"    
#>  [46] "include_interval"    "include_names"       "include_random"     
#>  [49] "include_response"    "include_smooth"      "iterations"         
#>  [52] "keep_iterations"     "keep_na"             "kr"                 
#>  [55] "lead_zero"           "length"              "level"              
#>  [58] "merge_parameters"    "missing"             "model"              
#>  [61] "model_component"     "n_bins"              "na.action"          
#>  [64] "newparams"           "null_as_ones"        "null_model"         
#>  [67] "numerics"            "object"              "objects"            
#>  [70] "only_models"         "parameters"          "population_size"    
#>  [73] "predict"             "predictions"         "preserve_range"     
#>  [76] "progress"            "protect_integers"    "range"              
#>  [79] "re.form"             "re_test"             "reference"          
#>  [82] "remove_na"           "remove_nonestimable" "response"           
#>  [85] "robust"              "se"                  "seed"               
#>  [88] "select"              "separator"           "shape"              
#>  [91] "source"              "split_nested"        "standardize"        
#>  [94] "statistic"           "style"               "style_negative"     
#>  [97] "style_positive"      "submodel"            "summary"            
#> [100] "tolerance"           "transf"              "transf_args"        
#> [103] "type"                "use.u"               "variables"          
#> [106] "vcov"                "vcov_args"           "verbose"            
#> [109] "weighted"            "what"                "width"              
#> [112] "width_high"          "width_low"           "x"                  
#> [115] "zap_small"          
#> 
#> $modelbased
#>  [1] "backend"             "by"                  "ci"                 
#>  [4] "collapse_group"      "comparison"          "contrast"           
#>  [7] "data"                "diagnostic"          "dispersion"         
#> [10] "effectsize"          "es_type"             "estimate"           
#> [13] "facet"               "format"              "full_labels"        
#> [16] "grid"                "group"               "include_grid"       
#> [19] "include_response"    "indices"             "iterations"         
#> [22] "join_dots"           "keep_iterations"     "line"               
#> [25] "method"              "model"               "numeric_as_discrete"
#> [28] "object"              "optional"            "p_adjust"           
#> [31] "point"               "pointrange"          "post_process"       
#> [34] "predict"             "predictor_name"      "preserve_names"     
#> [37] "ribbon"              "robust"              "row.names"          
#> [40] "select"              "show_data"           "show_residuals"     
#> [43] "strength"            "stringsAsFactors"    "test"               
#> [46] "transform"           "type"                "use_responsename"   
#> [49] "use_u"               "verbose"             "x"                  
#> [52] "y"                  
#> 
#> $performance
#>  [1] "ID"                "adjust"            "alpha"            
#>  [4] "alpha_dot"         "alternative"       "average"          
#>  [7] "bandwidth"         "base_size"         "by"               
#> [10] "caption"           "check"             "check_range"      
#> [13] "ci"                "colors"            "component"        
#> [16] "correct_bounds"    "detrend"           "digits"           
#> [19] "distribution"      "effects"           "estimator"        
#> [22] "factor_method"     "flatten"           "format"           
#> [25] "group"             "include_by"        "include_formula"  
#> [28] "iterations"        "k"                 "layout"           
#> [31] "maximum_dots"      "method"            "metrics"          
#> [34] "model"             "multivariate"      "n"                
#> [37] "n_obs"             "nsim"              "null_model"       
#> [40] "numeric_as_factor" "object"            "objects"          
#> [43] "optional"          "outlier_values"    "p_digits"         
#> [46] "panel"             "poly_cor"          "ppc_range"        
#> [49] "predictors"        "prior_odds"        "quantile_function"
#> [52] "re_formula"        "reference"         "residual_type"    
#> [55] "response"          "rotation"          "row.names"        
#> [58] "select"            "show_ci"           "show_dots"        
#> [61] "show_smooth"       "size_axis_title"   "size_dot"         
#> [64] "size_line"         "size_title"        "text_length"      
#> [67] "theme"             "threshold"         "time"             
#> [70] "tolerance"         "tolerance_factor"  "tolerance_numeric"
#> [73] "type"              "verbose"           "x"                
#> [76] "x_limits"          "zap_small"        
#> 
#> $parameters
#>   [1] "adjust"              "align"               "alternative"        
#>   [4] "as_draws"            "bf_prior"            "bootstrap"          
#>   [7] "brackets"            "caption"             "centrality"         
#>  [10] "ci"                  "ci_brackets"         "ci_digits"          
#>  [13] "ci_method"           "ci_random"           "ci_width"           
#>  [16] "cluster"             "cluster_groups"      "clusters"           
#>  [19] "column"              "column_labels"       "column_width"       
#>  [22] "component"           "data"                "df_error"           
#>  [25] "diagnostic"          "digits"              "direction"          
#>  [28] "dispersion"          "distance"            "dof"                
#>  [31] "drop"                "drop_parameters"     "effects"            
#>  [34] "es_type"             "exponentiate"        "factor_method"      
#>  [37] "font_size"           "footer"              "footer_digits"      
#>  [40] "force"               "format"              "group_level"        
#>  [43] "groups"              "include_ENP"         "include_IC"         
#>  [46] "include_info"        "include_intercept"   "include_proportions"
#>  [49] "include_pseudo"      "include_reference"   "include_response"   
#>  [52] "include_sigma"       "include_studies"     "index"              
#>  [55] "iterations"          "k"                   "keep"               
#>  [58] "keep_na"             "keep_parameters"     "labels"             
#>  [61] "lambda"              "line_padding"        "loadings_columns"   
#>  [64] "max_per_dimension"   "method"              "model"              
#>  [67] "n"                   "n_cpus"              "n_obs"              
#>  [70] "names"               "newdata"             "null"               
#>  [73] "object"              "optional"            "p_adjust"           
#>  [76] "p_digits"            "parallel"            "power"              
#>  [79] "pretty_names"        "priors"              "range"              
#>  [82] "re_test"             "robust"              "rope_ci"            
#>  [85] "rope_range"          "rotation"            "row.names"          
#>  [88] "rule"                "select"              "show_data"          
#>  [91] "show_formula"        "show_sigma"          "sort"               
#>  [94] "sparse"              "split_components"    "standardize"        
#>  [97] "steps"               "subtitle"            "table_wide"         
#> [100] "test"                "threshold"           "two_sd"             
#> [103] "type"                "variable_names"      "vcov"               
#> [106] "vcov_args"           "verbose"             "wb_component"       
#> [109] "x"                   "zap_small"          
#> 
#> $report
#>  [1] "as_is"              "centrality"         "digits"            
#>  [4] "dispersion"         "distribution"       "effectsize"        
#>  [7] "effectsize_method"  "exact"              "h0"                
#> [10] "h1"                 "include_ENP"        "include_IC"        
#> [13] "include_R"          "include_diagnostic" "include_effectsize"
#> [16] "include_intercept"  "interpretation"     "layout"            
#> [19] "levels_percentage"  "missing_percentage" "n"                 
#> [22] "n_entries"          "object"             "parameters"        
#> [25] "prefix"             "protect_ratio"      "range"             
#> [28] "summary"            "table"              "what"              
#> [31] "width"              "x"                 
#> 
#> $see
#>  [1] "alpha"                 "alpha_boxplot"         "alpha_dispersion"     
#>  [4] "alpha_dot"             "alpha_line"            "alpha_posteriors"     
#>  [7] "alpha_priors"          "alpha_rope"            "alpha_si"             
#> [10] "arrow_end_gap"         "base_size"             "caption"              
#> [13] "centrality"            "check_colliders"       "ci"                   
#> [16] "color_dispersion"      "color_error_bar"       "color_fill"           
#> [19] "color_highlight"       "color_rope"            "color_si"             
#> [22] "color_text"            "colors"                "component"            
#> [25] "data"                  "detrend"               "dispersion"           
#> [28] "dispersion_style"      "dodge_position"        "effect"               
#> [31] "elbow_threshold"       "error_bar"             "factor_node_size"     
#> [34] "fill_factors"          "fill_variables"        "flip"                 
#> [37] "grid"                  "highlight"             "label_values"         
#> [40] "log"                   "log_scale"             "margins"              
#> [43] "method"                "n_columns"             "n_pies"               
#> [46] "na_label"              "names_factors"         "normalize_height"     
#> [49] "panel"                 "predictor"             "prior_odds"           
#> [52] "priors"                "rescale_distance"      "show_data"            
#> [55] "show_density"          "show_direction"        "show_estimate"        
#> [58] "show_intercept"        "show_interval"         "show_labels"          
#> [61] "show_na"               "show_smooth"           "show_title"           
#> [64] "show_zero"             "size"                  "size_arrow"           
#> [67] "size_axis_title"       "size_bar"              "size_boxplot"         
#> [70] "size_line"             "size_point"            "size_text"            
#> [73] "size_title"            "sort"                  "spacing_text"         
#> [76] "stack"                 "style"                 "support_only"         
#> [79] "theme"                 "threshold_coefficient" "threshold_p"          
#> [82] "title"                 "transform"             "type"                 
#> [85] "value"                 "verbose"               "weight_points"        
#> [88] "which"                 "x"                     "x_limits"             
#> 

easystats_arguments(argument = "dispersion")
#> $bayestestR
#>  [1] "describe_posterior.BFBayesFactor"        
#>  [2] "describe_posterior.BGGM"                 
#>  [3] "describe_posterior.CmdStanFit"           
#>  [4] "describe_posterior.MCMCglmm"             
#>  [5] "describe_posterior.bamlss"               
#>  [6] "describe_posterior.bayesQR"              
#>  [7] "describe_posterior.bcplm"                
#>  [8] "describe_posterior.blavaan"              
#>  [9] "describe_posterior.blrm"                 
#> [10] "describe_posterior.brmsfit"              
#> [11] "describe_posterior.comparisons"          
#> [12] "describe_posterior.data.frame"           
#> [13] "describe_posterior.double"               
#> [14] "describe_posterior.draws"                
#> [15] "describe_posterior.effectsize_std_params"
#> [16] "describe_posterior.emmGrid"              
#> [17] "describe_posterior.emm_list"             
#> [18] "describe_posterior.get_predicted"        
#> [19] "describe_posterior.mcmc"                 
#> [20] "describe_posterior.mcmc.list"            
#> [21] "describe_posterior.numeric"              
#> [22] "describe_posterior.predictions"          
#> [23] "describe_posterior.rvar"                 
#> [24] "describe_posterior.sim"                  
#> [25] "describe_posterior.sim.merMod"           
#> [26] "describe_posterior.slopes"               
#> [27] "describe_posterior.stanfit"              
#> [28] "describe_posterior.stanmvreg"            
#> [29] "describe_posterior.stanreg"              
#> [30] "point_estimate.BFBayesFactor"            
#> [31] "point_estimate.BGGM"                     
#> [32] "point_estimate.CmdStanFit"               
#> [33] "point_estimate.MCMCglmm"                 
#> [34] "point_estimate.bamlss"                   
#> [35] "point_estimate.bayesQR"                  
#> [36] "point_estimate.bcplm"                    
#> [37] "point_estimate.blavaan"                  
#> [38] "point_estimate.blrm"                     
#> [39] "point_estimate.brmsfit"                  
#> [40] "point_estimate.comparisons"              
#> [41] "point_estimate.data.frame"               
#> [42] "point_estimate.draws"                    
#> [43] "point_estimate.emmGrid"                  
#> [44] "point_estimate.emm_list"                 
#> [45] "point_estimate.get_predicted"            
#> [46] "point_estimate.mcmc"                     
#> [47] "point_estimate.mcmc.list"                
#> [48] "point_estimate.numeric"                  
#> [49] "point_estimate.predictions"              
#> [50] "point_estimate.rvar"                     
#> [51] "point_estimate.sim"                      
#> [52] "point_estimate.sim.merMod"               
#> [53] "point_estimate.slopes"                   
#> [54] "point_estimate.stanfit"                  
#> [55] "point_estimate.stanreg"                  
#> 
#> $datawizard
#> [1] "describe_distribution.character"  "describe_distribution.data.frame"
#> [3] "describe_distribution.factor"     "describe_distribution.grouped_df"
#> [5] "describe_distribution.list"       "describe_distribution.numeric"   
#> 
#> $modelbased
#> [1] "estimate_grouplevel.brmsfit" "estimate_grouplevel.stanreg"
#> 
#> $parameters
#>  [1] "model_parameters.BFBayesFactor" "model_parameters.BGGM"         
#>  [3] "model_parameters.MCMCglmm"      "model_parameters.bamlss"       
#>  [5] "model_parameters.bayesQR"       "model_parameters.bcplm"        
#>  [7] "model_parameters.befa"          "model_parameters.blavaan"      
#>  [9] "model_parameters.blrm"          "model_parameters.brmsfit"      
#> [11] "model_parameters.draws"         "model_parameters.emmGrid"      
#> [13] "model_parameters.stanfit"       "model_parameters.stanmvreg"    
#> [15] "model_parameters.stanreg"      
#> 
#> $report
#>  [1] "report.data.frame"            "report.grouped_df"           
#>  [3] "report.numeric"               "report_parameters.data.frame"
#>  [5] "report_parameters.grouped_df" "report_parameters.numeric"   
#>  [7] "report_statistics.data.frame" "report_statistics.grouped_df"
#>  [9] "report_statistics.numeric"    "report_table.data.frame"     
#> [11] "report_table.grouped_df"      "report_table.numeric"        
#> [13] "report_text.data.frame"       "report_text.grouped_df"      
#> [15] "report_text.numeric"         
#> 
#> $see
#> [1] "plot.see_parameters_distribution"
#> 

easystats_arguments(method = "get_parameters")
#> $insight
#>  [1] "centrality"       "component"        "effects"          "iterations"      
#>  [5] "merge_parameters" "parameters"       "progress"         "standardize"     
#>  [9] "summary"          "verbose"          "x"               
#> 

out <- easystats_arguments(method = "describe_posterior", argument = "dispersion")
insight::export_table(out, format = "html")


  

Function
```
