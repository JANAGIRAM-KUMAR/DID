// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract IdentityVerification {

    address public admin;

    constructor() {
        admin = msg.sender;
    }

    modifier onlyAdmin() {
        require(msg.sender == admin, "Not admin");
        _;
    }

    struct Certificate {
        bytes32 certHash;
        address institution;
        string qualification;
        bool exists;
    }

    // studentId => Certificate
    mapping(address => Certificate) public certificates;

    mapping(address => bool) public institutions;

    /// Register institution
    function addInstitution(address _inst) external onlyAdmin {
        institutions[_inst] = true;
    }

    /// Upload certificate hash
    function uploadCertificate(
        address student,
        bytes32 certHash,
        string calldata qualification
    ) external {
        require(institutions[msg.sender], "Not institution");

        certificates[student] = Certificate(
            certHash,
            msg.sender,
            qualification,
            true
        );
    }

    /// Verify student
    function verifyStudent(address student, bytes32 hashToVerify)
        external
        view
        returns (bool, string memory)
    {
        Certificate memory cert = certificates[student];
        require(cert.exists, "No certificate");

        return (cert.certHash == hashToVerify, cert.qualification);
    }
}
