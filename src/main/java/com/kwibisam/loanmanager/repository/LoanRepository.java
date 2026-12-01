package com.kwibisam.loanmanager.repository;

import com.kwibisam.loanmanager.domain.Loan;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.CrudRepository;

import java.util.List;

public interface LoanRepository extends JpaRepository<Loan, Long> {
    public List<Loan> findByStatus(String status);
    public List<Loan> findByIsDisbursed(Boolean isDisbursed);

    @Query("SELECT COUNT(l) FROM Loan l")
    long countAllLoans();

    List<Loan> findByIsDisbursedTrue();

    long countByIsDisbursedTrue();
    @Query("SELECT COALESCE(SUM(l.loanAmount), 0) FROM Loan l WHERE l.isDisbursed = true")
    Double sumOfDisbursedLoanAmounts();


}
