// This file contains the Move implementation of the escrow contract, which includes functions for locking and releasing funds based on hashlock and timelock conditions.

module Escrow {
    struct Escrow {
        pub let sender: address;
        pub let receiver: address;
        pub let amount: u64;
        pub let hashlock: vector<u8>;
        pub let timelock: u64;
        pub let is_locked: bool;

        // Constructor for the Escrow struct
        public fun new(sender: address, receiver: address, amount: u64, hashlock: vector<u8>, timelock: u64): Escrow {
            Escrow {
                sender,
                receiver,
                amount,
                hashlock,
                timelock,
                is_locked: true
            }
        }

        // Function to release funds if conditions are met
        public fun release(secret: vector<u8>) {
            assert(is_locked, 1); // Ensure the escrow is locked
            assert(hashlock == hash(secret), 2); // Check hashlock
            is_locked = false; // Unlock the escrow
            // Logic to transfer funds to the receiver would go here
        }

        // Function to refund the sender after the timelock expires
        public fun refund(current_time: u64) {
            assert(is_locked, 1); // Ensure the escrow is locked
            assert(current_time >= timelock, 3); // Check if timelock has expired
            is_locked = false; // Unlock the escrow
            // Logic to transfer funds back to the sender would go here
        }

        // Helper function to compute the hash of a secret
        public fun hash(secret: vector<u8>): vector<u8> {
            // Implement hashing logic here
            // This is a placeholder for the actual hash function
            return secret; // Replace with actual hash computation
        }
    }
}