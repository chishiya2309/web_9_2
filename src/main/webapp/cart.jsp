<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Cart - Murach's Java Servlets</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>

<div class="container">
    <header class="page-header">
        <h1>Your Shopping Cart</h1>
    </header>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th class="center">Qty</th>
                    <th>Description</th>
                    <th class="right">Price</th>
                    <th class="right">Total</th>
                    <th class="center">Action</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty cart.items}">
                        <tr>
                            <td colspan="5" class="center empty-cart-msg">
                                Your cart is currently empty.
                            </td>
                        </tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="item" items="${cart.items}">
                            <tr>
                                <td class="center qty-column">
                                    <form action="cart" method="post" class="qty-form">
                                        <input type="hidden" name="productCode" value="${item.product.code}">
                                        <input type="number" name="quantity" value="${item.quantity}" class="qty-input" min="1">
                                        <button type="submit" class="btn-update" title="Update Quantity">↻</button>
                                    </form>
                                </td>
                                <td class="product-name">${item.product.description}</td>
                                <td class="right price">${item.product.priceCurrencyFormat}</td>
                                <td class="right price total-price">${item.totalCurrencyFormat}</td>
                                <td class="center">
                                    <a href="cart?productCode=${item.product.code}&amp;quantity=0" class="btn-remove">Remove</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>

    <p class="help-text">* Change quantity and click the refresh icon (↻) or press Enter Key to update.</p>

    <div class="cart-actions">
        <div class="action-left">
            <form action="cart" method="post">
                <input type="hidden" name="action" value="shop">
                <input type="submit" value="← Continue Shopping" class="btn-secondary">
            </form>
        </div>

        <div class="action-right">
            <form action="checkout.jsp" method="post">
                <input type="hidden" name="action" value="checkout">
                <input type="submit" value="Proceed to Checkout →" class="btn-primary">
            </form>
        </div>
    </div>
</div>

</body>
</html>