// // SPDX-License-Identifier: MIT
// pragma solidity ^0.8.20;

// contract DecentralizedIdentity {

//     /* ───────── DATA STRUCTURE ───────── */

//     struct Identity {
//         bytes32 identityHash;   // Proof of identity (hash of documents)
//         address verifier;       // Trusted verifier
//         bool isVerified;        // Active or revoked
//         uint256 verifiedAt;     // Timestamp
//     }

//     /* ───────── STORAGE ───────── */

//     mapping(address => Identity) private identities;
//     mapping(address => bool) public trustedVerifiers;

//     address public owner;

//     /* ───────── EVENTS ───────── */

//     event VerifierAdded(address verifier);
//     event VerifierRemoved(address verifier);
//     event IdentityVerified(address user, address verifier);
//     event IdentityRevoked(address user);

//     /* ───────── MODIFIERS ───────── */

//     modifier onlyOwner() {
//         require(msg.sender == owner, "Only owner allowed");
//         _;
//     }

//     modifier onlyVerifier() {
//         require(trustedVerifiers[msg.sender], "Not a trusted verifier");
//         _;
//     }

//     /* ───────── CONSTRUCTOR ───────── */

//     constructor() {
//         owner = msg.sender;
//     }

//     /* ───────── VERIFIER MANAGEMENT ───────── */

//     function addVerifier(address verifier) external onlyOwner {
//         trustedVerifiers[verifier] = true;
//         emit VerifierAdded(verifier);
//     }

//     function removeVerifier(address verifier) external onlyOwner {
//         trustedVerifiers[verifier] = false;
//         emit VerifierRemoved(verifier);
//     }

//     /* ───────── IDENTITY VERIFICATION ───────── */

//     function verifyUserIdentity(
//         address user,
//         bytes32 identityHash
//     ) external onlyVerifier {

//         identities[user] = Identity({
//             identityHash: identityHash,
//             verifier: msg.sender,
//             isVerified: true,
//             verifiedAt: block.timestamp
//         });

//         emit IdentityVerified(user, msg.sender);
//     }

//     /* ───────── REVOCATION ───────── */

//     function revokeIdentity(address user) external onlyVerifier {
//         require(identities[user].isVerified, "Identity not active");

//         identities[user].isVerified = false;

//         emit IdentityRevoked(user);
//     }

//     /* ───────── PUBLIC VERIFICATION ───────── */

//     function checkIdentity(address user)
//         external
//         view
//         returns (
//             bool isVerified,
//             address verifier,
//             uint256 verifiedAt
//         )
//     {
//         Identity memory id = identities[user];
//         return (id.isVerified, id.verifier, id.verifiedAt);
//     }
// }
