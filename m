Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755961;
	b=uVyvdQ1S9xHt6j/5iJDQsz944eFYEvZGL24KlCe/+oBJzH2mM5AvkAoXdhmsAHQLqJpr
	 Pug2nr2YY0rMmqzg7FWIXrXLzf3VFNAFvvU6qP5UC6RQQeNuJpl/Lgf79n6fhLx6zuUL1
	 /xxDrJ0tl4PqwroTZnZ6ve0/Eqkc+b+YoNd8xCf3sw0Neg9xE0cYtaW6aHGv+n80M5DaU
	 Fycrw5LB8OXVjb89fUOsJQNL+n6qHTBKWte9lqqRKI+oiDgx1FOaIqTr8IahBORNlArc0
	 sPL3tIi4MjkJFE8XpEDG0YI2xOWCrdvWIcNqP/M8R0PGHu4hIE7HNuNFlzxVx1T3lKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755961;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QKkAYmCBX41j/UQ+2E5AiG/M3SWPFPsQ5KsvDjGYdA4=;
	b=5lC+TjaF2fdaBqc7/Bb9pHi2xd9nDZKAZ8pdZ384JCfJje9SAjY6rBJ/+KiaOdQ2gZDo
	 HcO9sWHcrIQ6+AhckvbpZpdaJvqrQFbcueVBB7KGMKpk61HalkFV+vb5KntDkfPKm4WDf
	 QE8uhLQF3TL24FS9XOaJbEF3Dtk0WP/DvSvZOB40dpK7/3UXY/rMyrwc1454J8SaxZKzL
	 70hpgiNn3NVgY1lwT+1yM9clO4PcqTCq0WzHINhgI31Bg3Xx1nhUHGTwpY2yv0UWQywkk
	 U+Uw7eaODAwYj6t1gcwxqarEqapdnHEKlyua3dB1oSjUaq5ABDiJvnoOK3SiMZYrRUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZiPV/5zl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43661606A6A9;
	Sun, 20 Dec 2026 08:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiPV/5zl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755960;
	b=18jxvimEP7st7+1W6CCJsYs0VL5xs/VYFxDnUaXuPHDjyvwXnnQVSMJrPtiE/j9QLp+P
	 XES4zvB8PFEGna2UUKwNz5JFbKngSpQ5UmzrTf06nMG8OmJWaZAhSgBrF8lJf2RKFW+SB
	 uczV1n2sIsde4rp7s2NzV/h/6NchraVKHwvcW3G9C/5jONTghK31L1eEo5c8rjInDmqOR
	 COhIAzuQeUngbvZ3cC/wn3THS7o1r6idD4mcbXXEkFGgLZAKRuLofdMdL6ziEPwYm84c5
	 WvHKuJqCT1xDG5IXImsviQBQydhIrb6AHblxguy3AW/X33usIhlYGOpJiPTdzc1Qx9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755960;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QKkAYmCBX41j/UQ+2E5AiG/M3SWPFPsQ5KsvDjGYdA4=;
	b=sF4jnYHWmBy267X7Wae4nKjjF5uE96Wi4iE84B0fl9bhI9Paysuj2MbNJSkAJGzL6EOJ
	 Zuu6UlmEizHGjSulB99ElGGpl1vhz/DUZpaC5LmgwPr98Aemo2NUtmxju5di4bysBpQQv
	 86P4Gpx2QQAzB4ugYcRU88VcEMiRhs9m90XIGemSDFWAplYTNDPin/D9lub6C08k1WtgX
	 74lJSwIjq+BlxvV0YM0/J76rJmPazT2wfSwbxd+H1a8TwAqJF8gaf249g1pppELAEmuS5
	 GiQzr13hBjmc0vHFZBFW0nwMFN5GVDVYilfPyfch101T34QXd7666eZT2szfBRxutkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 63F321F000E8;
	Sun, 20 Dec 2026 08:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755960;
	bh=QKkAYmCBX41j/UQ+2E5AiG/M3SWPFPsQ5KsvDjGYdA4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZiPV/5zlQyooVEIeHelGgCLwZdzy2ewm1XokLOvgyanUS26/F2WvLzEE7GfljSNQ9
	 y65mkZm+gezAJWOaEr/MY/rbTzTryHhmSBOud4XaT75HkT+Nx+6NMdHFnYM0XFyMZ3
	 mnOZurr5vSqAFOeWhp+aHFegQ8yvSsffuUzaODGm5DT7NBgxud2516qgEtle8KU5bi
	 S0NX7OBhSwp93NYGLG90qg9CBSMz+xPEWbG6uNPQo0PdEAjVgUNzGrCJKdorl2PFug
	 ftCMyXOuYsBWGFRxQ3ow7fyxtQX5msRc7l8+tW3t2XIR4iGmxSesRFOBHyLp22az/2
	 1K4QBu1i9WIQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7789355BD2;
	Sun, 20 Dec 2026 08:39:18 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 20 Dec 2026 03:39:20 -0500
Subject: [PATCH RFC net v6 05/10] net/iucv: factor out the HiperSockets
 frame dispatch and state changes
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-b4-disp-d4e86ca3-v6-5-fdf21043a3b3@proton.me>
References: <20261220-b4-disp-d4e86ca3-v6-0-fdf21043a3b3@proton.me>
In-Reply-To: <20261220-b4-disp-d4e86ca3-v6-0-fdf21043a3b3@proton.me>
To: Willem de Bruijn <willemb@google.com>, 
 Hidayath Khan <hidayath@linux.ibm.com>, 
 Alexandra Winter <wintera@linux.ibm.com>, 
 "David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, 
 Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>
Cc: linux-kernel@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>, 
 Thorsten Winkler <twinkler@linux.ibm.com>, Simon Horman <horms@kernel.org>, 
 linux-s390@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755956; l=7935;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=llMc6PLmH7RyWkqPvsAmsqybqvXoJY9ukT1Mt9aXjEU=;
 b=1PS1IM6GHbl2s5DLMHATg9sJjQBAZ238mfBZ0WKETTLSFFDymNjY1KwkH4iqtTeB/ojhGZXnK
 JTT+WIhpYFjD/gkH9wWZC8dn5Iwdukm70BeZOOFA3ZZq2OtBsakrkJk
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

Move the switch on the frame type out of afiucv_hs_rcv() into
afiucv_hs_dispatch(), and the state changes a SYN|ACK, a SYN|FIN and a
FIN make into afiucv_hs_synack(), afiucv_hs_synfin() and
afiucv_hs_fin(). The three are still called under the bh_lock_sock() of
their callbacks, which now test sk where they tested iucv_sk(sk), a
cast of it. They are defined ahead of iucv_proto: the next patch
reaches them from proto->release_cb. afiucv_hs_synfin() and
afiucv_hs_fin() are the same for now and stay two: a later patch sets
RCV_SHUTDOWN in the second only.

No functional change. The next patch runs the dispatch from a second
place and the three state changes from the task that owns the socket.

Cc: stable@vger.kernel.org # 6.18.x, needed by the next patch
Tested-by: Hidayath Khan <hidayath@linux.ibm.com>
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
v6: no change; Tested-by from Hidayath [8].
v5: https://lore.kernel.org/netdev/20261203-b4-disp-8029c32d-v5-5-0bce531e20d0@proton.me/
v4: https://lore.kernel.org/netdev/20261114-b4-disp-fc0634a3-v4-5-f96c506447ce@proton.me/
v3: https://lore.kernel.org/netdev/20261110-b4-disp-2a6b4364-v3-4-35677b68e697@proton.me/

checkpatch asks for a Fixes: tag because of the stable line. There is
none to give: the patch fixes nothing and is marked for stable only so
that 6/10 applies there.

No functional change, by inspection; v5's notes (link above) have the
test of that on v5. v6 gives v5's result in v5's default, z/VM and
opt-in tests (cover letter).

[n]: the references of the cover letter.
---
 net/iucv/af_iucv.c | 155 ++++++++++++++++++++++++++++++++++-------------------
 1 file changed, 99 insertions(+), 56 deletions(-)

diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index 9a98d032e46c..541a1a4b94b3 100644
--- a/net/iucv/af_iucv.c
+++ b/net/iucv/af_iucv.c
@@ -39,6 +39,44 @@
 
 static char iucv_userid[80];
 
+/**
+ * afiucv_hs_synack() - connect a socket, on the SYN|ACK to its SYN
+ * @sk:		the socket, in IUCV_BOUND
+ * @window:	the window in the SYN|ACK: the frames the peer takes from us
+ *
+ * Context: Softirq, under bh_lock_sock().
+ */
+static void afiucv_hs_synack(struct sock *sk, u16 window)
+{
+	iucv_sk(sk)->msglimit_peer = window;
+	sk->sk_state = IUCV_CONNECTED;
+	sk->sk_state_change(sk);
+}
+
+/**
+ * afiucv_hs_synfin() - refuse a socket, on the SYN|FIN to its SYN
+ * @sk:		the socket, in IUCV_BOUND
+ *
+ * Context: As afiucv_hs_synack().
+ */
+static void afiucv_hs_synfin(struct sock *sk)
+{
+	sk->sk_state = IUCV_DISCONN;
+	sk->sk_state_change(sk);
+}
+
+/**
+ * afiucv_hs_fin() - disconnect a socket, on the FIN of its peer
+ * @sk:		the socket, in IUCV_CONNECTED
+ *
+ * Context: As afiucv_hs_synack().
+ */
+static void afiucv_hs_fin(struct sock *sk)
+{
+	sk->sk_state = IUCV_DISCONN;
+	sk->sk_state_change(sk);
+}
+
 static struct proto iucv_proto = {
 	.name		= "AF_IUCV",
 	.owner		= THIS_MODULE,
@@ -2041,18 +2079,14 @@ static int afiucv_hs_callback_syn(struct sock *sk, struct sk_buff *skb)
  */
 static int afiucv_hs_callback_synack(struct sock *sk, struct sk_buff *skb)
 {
-	struct iucv_sock *iucv = iucv_sk(sk);
-
-	if (!iucv || sk->sk_state != IUCV_BOUND ||
-	    !READ_ONCE(iucv->syn_sent)) {
+	if (!sk || sk->sk_state != IUCV_BOUND ||
+	    !READ_ONCE(iucv_sk(sk)->syn_sent)) {
 		kfree_skb(skb);
 		return NET_RX_SUCCESS;
 	}
 
 	bh_lock_sock(sk);
-	iucv->msglimit_peer = iucv_trans_hdr(skb)->window;
-	sk->sk_state = IUCV_CONNECTED;
-	sk->sk_state_change(sk);
+	afiucv_hs_synack(sk, iucv_trans_hdr(skb)->window);
 	bh_unlock_sock(sk);
 	consume_skb(skb);
 	return NET_RX_SUCCESS;
@@ -2063,17 +2097,14 @@ static int afiucv_hs_callback_synack(struct sock *sk, struct sk_buff *skb)
  */
 static int afiucv_hs_callback_synfin(struct sock *sk, struct sk_buff *skb)
 {
-	struct iucv_sock *iucv = iucv_sk(sk);
-
-	if (!iucv || sk->sk_state != IUCV_BOUND ||
-	    !READ_ONCE(iucv->syn_sent)) {
+	if (!sk || sk->sk_state != IUCV_BOUND ||
+	    !READ_ONCE(iucv_sk(sk)->syn_sent)) {
 		kfree_skb(skb);
 		return NET_RX_SUCCESS;
 	}
 
 	bh_lock_sock(sk);
-	sk->sk_state = IUCV_DISCONN;
-	sk->sk_state_change(sk);
+	afiucv_hs_synfin(sk);
 	bh_unlock_sock(sk);
 	consume_skb(skb);
 	return NET_RX_SUCCESS;
@@ -2084,19 +2115,15 @@ static int afiucv_hs_callback_synfin(struct sock *sk, struct sk_buff *skb)
  */
 static int afiucv_hs_callback_fin(struct sock *sk, struct sk_buff *skb)
 {
-	struct iucv_sock *iucv = iucv_sk(sk);
-
 	/* other end of connection closed */
-	if (!iucv) {
+	if (!sk) {
 		kfree_skb(skb);
 		return NET_RX_SUCCESS;
 	}
 
 	bh_lock_sock(sk);
-	if (sk->sk_state == IUCV_CONNECTED) {
-		sk->sk_state = IUCV_DISCONN;
-		sk->sk_state_change(sk);
-	}
+	if (sk->sk_state == IUCV_CONNECTED)
+		afiucv_hs_fin(sk);
 	bh_unlock_sock(sk);
 	consume_skb(skb);
 	return NET_RX_SUCCESS;
@@ -2164,6 +2191,57 @@ static int afiucv_hs_callback_rx(struct sock *sk, struct sk_buff *skb)
 	return NET_RX_SUCCESS;
 }
 
+/**
+ * afiucv_hs_dispatch() - run the callback of a frame
+ * @sk:		the socket the frame is for, or NULL if there is none
+ * @skb:	the frame
+ *
+ * Context: Softirq.
+ * Return: NET_RX_SUCCESS.
+ */
+static int afiucv_hs_dispatch(struct sock *sk, struct sk_buff *skb)
+{
+	struct af_iucv_trans_hdr *trans_hdr = iucv_trans_hdr(skb);
+	int err = NET_RX_SUCCESS;
+
+	switch (trans_hdr->flags) {
+	case AF_IUCV_FLAG_SYN:
+		/* connect request */
+		err = afiucv_hs_callback_syn(sk, skb);
+		break;
+	case (AF_IUCV_FLAG_SYN | AF_IUCV_FLAG_ACK):
+		/* connect request confirmed */
+		err = afiucv_hs_callback_synack(sk, skb);
+		break;
+	case (AF_IUCV_FLAG_SYN | AF_IUCV_FLAG_FIN):
+		/* connect request refused */
+		err = afiucv_hs_callback_synfin(sk, skb);
+		break;
+	case (AF_IUCV_FLAG_FIN):
+		/* close request */
+		err = afiucv_hs_callback_fin(sk, skb);
+		break;
+	case (AF_IUCV_FLAG_WIN):
+		err = afiucv_hs_callback_win(sk, skb);
+		if (skb->len == sizeof(struct af_iucv_trans_hdr)) {
+			consume_skb(skb);
+			break;
+		}
+		fallthrough;	/* and receive non-zero length data */
+	case (AF_IUCV_FLAG_SHT):
+		/* shutdown request */
+		fallthrough;	/* and receive zero length data */
+	case 0:
+		/* plain data frame */
+		IUCV_SKB_CB(skb)->class = trans_hdr->iucv_hdr.class;
+		err = afiucv_hs_callback_rx(sk, skb);
+		break;
+	default:
+		kfree_skb(skb);
+	}
+	return err;
+}
+
 /*
  * afiucv_hs_rcv() - base function for arriving data through HiperSockets
  *                   transport
@@ -2244,42 +2322,7 @@ static int afiucv_hs_rcv(struct sk_buff *skb, struct net_device *dev,
 	 data -> send FIN
 	 SYN|ACK, SYN|FIN, FIN -> no action? */
 
-	switch (trans_hdr->flags) {
-	case AF_IUCV_FLAG_SYN:
-		/* connect request */
-		err = afiucv_hs_callback_syn(sk, skb);
-		break;
-	case (AF_IUCV_FLAG_SYN | AF_IUCV_FLAG_ACK):
-		/* connect request confirmed */
-		err = afiucv_hs_callback_synack(sk, skb);
-		break;
-	case (AF_IUCV_FLAG_SYN | AF_IUCV_FLAG_FIN):
-		/* connect request refused */
-		err = afiucv_hs_callback_synfin(sk, skb);
-		break;
-	case (AF_IUCV_FLAG_FIN):
-		/* close request */
-		err = afiucv_hs_callback_fin(sk, skb);
-		break;
-	case (AF_IUCV_FLAG_WIN):
-		err = afiucv_hs_callback_win(sk, skb);
-		if (skb->len == sizeof(struct af_iucv_trans_hdr)) {
-			consume_skb(skb);
-			break;
-		}
-		fallthrough;	/* and receive non-zero length data */
-	case (AF_IUCV_FLAG_SHT):
-		/* shutdown request */
-		fallthrough;	/* and receive zero length data */
-	case 0:
-		/* plain data frame */
-		IUCV_SKB_CB(skb)->class = trans_hdr->iucv_hdr.class;
-		err = afiucv_hs_callback_rx(sk, skb);
-		break;
-	default:
-		kfree_skb(skb);
-	}
-
+	err = afiucv_hs_dispatch(sk, skb);
 	if (sk)
 		sock_put(sk);
 	return err;

-- 
2.56.1


