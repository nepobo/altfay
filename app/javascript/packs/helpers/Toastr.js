const toastr = require("./../../../../vendor/assets/javascripts/toastr.min.js")
toastr.options.timeOut = 8000
export function toastrNotification(opts) {
  if (opts.success) {
    toastr.success(opts.message, opts.title)      
  } else {
    toastr.error(opts.message, opts.title)            
  }
}
