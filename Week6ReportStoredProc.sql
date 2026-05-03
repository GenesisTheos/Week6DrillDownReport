use ap

CREATE PROCEDURE spGetInvoices
	@VendorID INT = NULL
AS
BEGIN
	SELECT * FROM Invoices
	WHERE (@VendorID=VendorID OR @VendorID IS NULL)
END;

exec spGetInvoices