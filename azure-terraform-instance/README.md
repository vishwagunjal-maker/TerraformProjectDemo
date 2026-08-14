 Project Layout

 ├── provider.tf         # Provider configuration (uses variables)
├── variables.tf        # Centralized variable definitions
├── terraform.tfvars    # Actual values for variables
├── main.tf             # Base instance definition
├── CPUs&RAMChanges.tf  # Hardware (CPU/RAM/shape) overrides
└── disk.tf             # Boot volume resize overrides
