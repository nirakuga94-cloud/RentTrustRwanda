// SPDX-License-Identifier: MIT
pragma solidity ^0.8.34;

contract RentTrustRwanda {

    // Rental agreement information
    struct RentalAgreement {
        address landlord;
        address ukodesha;
        uint256 monthlyRent;
        bool active;
    }

    // Rent payment information
    struct Payment {
        uint256 agreementId;
        uint256 amount;
        uint256 timestamp;
        bool confirmed;
    }

    // Counters
    uint256 public agreementCount;
    uint256 public paymentCount;

    // Store rental agreements and payments
    mapping(uint256 => RentalAgreement) public agreements;
    mapping(uint256 => Payment) public payments;

    // Events
    event AgreementCreated(
        uint256 agreementId,
        address landlord,
        address ukodesha
    );

    event PaymentRecorded(
        uint256 paymentId,
        uint256 agreementId,
        uint256 amount
    );

    event PaymentConfirmed(
        uint256 paymentId
    );

    // Create a rental agreement
    function createAgreement(
        address _ukodesha,
        uint256 _monthlyRent
    ) public {

        require(
            _ukodesha != address(0),
            "Invalid ukodesha address"
        );

        require(
            _monthlyRent > 0,
            "Rent must be greater than zero"
        );

        agreementCount++;

        agreements[agreementCount] = RentalAgreement({
            landlord: msg.sender,
            ukodesha: _ukodesha,
            monthlyRent: _monthlyRent,
            active: true
        });

        emit AgreementCreated(
            agreementCount,
            msg.sender,
            _ukodesha
        );
    }

    // Record rent payment
    function recordPayment(
        uint256 _agreementId,
        uint256 _amount
    ) public {

        RentalAgreement memory agreement =
            agreements[_agreementId];

        require(
            agreement.active,
            "Rental agreement is not active"
        );

        require(
            msg.sender == agreement.landlord,
            "Only landlord can record payment"
        );

        require(
            _amount > 0,
            "Payment amount must be greater than zero"
        );

        paymentCount++;

        payments[paymentCount] = Payment({
            agreementId: _agreementId,
            amount: _amount,
            timestamp: block.timestamp,
            confirmed: false
        });

        emit PaymentRecorded(
            paymentCount,
            _agreementId,
            _amount
        );
    }

    // Ukodesha confirms rent payment
    function confirmPayment(
        uint256 _paymentId
    ) public {

        Payment storage payment =
            payments[_paymentId];

        require(
            payment.timestamp != 0,
            "Payment does not exist"
        );

        RentalAgreement memory agreement =
            agreements[payment.agreementId];

        require(
            msg.sender == agreement.ukodesha,
            "Only ukodesha can confirm payment"
        );

        require(
            !payment.confirmed,
            "Payment already confirmed"
        );

        payment.confirmed = true;

        emit PaymentConfirmed(_paymentId);
    }

    // View rental agreement information
    function getAgreement(
        uint256 _agreementId
    )
        public
        view
        returns (
            address landlord,
            address ukodesha,
            uint256 monthlyRent,
            bool active
        )
    {
        require(
            _agreementId > 0 &&
            _agreementId <= agreementCount,
            "Agreement does not exist"
        );

        RentalAgreement memory agreement =
            agreements[_agreementId];

        return (
            agreement.landlord,
            agreement.ukodesha,
            agreement.monthlyRent,
            agreement.active
        );
    }

    // View payment information
    function getPayment(
        uint256 _paymentId
    )
        public
        view
        returns (
            uint256 agreementId,
            uint256 amount,
            uint256 timestamp,
            bool confirmed
        )
    {
        require(
            _paymentId > 0 &&
            _paymentId <= paymentCount,
            "Payment does not exist"
        );

        Payment memory payment =
            payments[_paymentId];

        return (
            payment.agreementId,
            payment.amount,
            payment.timestamp,
            payment.confirmed
        );
    }
}