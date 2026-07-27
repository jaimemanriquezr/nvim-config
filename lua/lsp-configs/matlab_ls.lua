if string.find(vim.fn.hostname(), 'cosmos') then
  return {
    settings = {
      MATLAB = {
        installPath = '/sw/pkg/matlab/R2025b',
        matlabConnectionTiming = 'onDemand',
        indexWorkspace = true,
        telemetry = false,
      },
    },
  }
else
  return {
    settings = {
      MATLAB = {
        installPath = '/Applications/MATLAB_R2025b.app',
        matlabConnectionTiming = 'onDemand',
        indexWorkspace = true,
        telemetry = false,
      },
    },
  }
end
