// SPDX-License-Identifier: LicenseRef-DCL-1.0
// SPDX-FileCopyrightText: Copyright (c) 2020 Rain Open Source Software Ltd
pragma solidity =0.8.25;

import {Build, GeneratedContract} from "script/Build.sol";
import {DeployCandidate} from "rain-deploy-0.1.47/src/abstract/RainDeploySuitesBase.sol";

/// @title BuildHarness
/// @notice External seam onto `Build`'s internal declarations.
contract BuildHarness is Build {
    function externalGeneratedContracts() external view returns (GeneratedContract[] memory) {
        return generatedContracts(declaration());
    }

    function externalSnapshotContractNames() external view returns (string[] memory) {
        return snapshotContractNames(generatedContracts(declaration()));
    }

    function externalCandidateSuites() external view returns (DeployCandidate[] memory) {
        return checkedCandidateSuites(declaration());
    }
}
