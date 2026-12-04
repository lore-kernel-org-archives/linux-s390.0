Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796353338;
	b=kaxkJvN5mLlONFE4F6VKqz7s+X3VFv9HJrbcTncUsVfOEIot9QIFi7XBcmVzvZ3mHduB
	 nuI0dnznTiC0WW85XpraXuMtQtIgyAsSzCsfkzBHYlMB/M8I1uhq5mzQUczddX9qiwcio
	 iKehk31+BWyvppF7eZ0an2xXXR4sXn6RVSubvxQkvt/lH27GXYC1gQBm67CNWAT153boK
	 pdJcdtjUGa4/S7+skIGTYTM68pwz0ziDfFsBlWqz/G9FO4rZcg5putOrcRXnx/DxI32aN
	 vWeA95FJQh2L3OZlWueLg651hfxU/BocmTuy+bDo3848Bw+t2SSZ0ELddaENwCJWNOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353338;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nyQLtIdMZ13nIOMxAqdW8MopIemXJ4nxrAg3yLHwGIk=;
	b=1NnGWgdnD4fC+jz9sQiG6J6O5sXXtSwtkPIvWOTcpM3CmxgJkV4KC+4TGViIyfscztKQ
	 ZmjbR8c6s9gYyF1hdZZnuXikjNpdpiCTP6FxWp+Viqcv9/wLljk9rF4w3ueJsmqpFrUiT
	 +d/6iI29vsnrwwWVBjaCZD3M1hJ5MokOnTCloBZR2lWSuJeYnA2kU0zLUJt3EkJyKHHgC
	 dcPRMDikiyrQH8R/v0a7CSNxw5LppDidrwKgmzMB0GqWXp7/an24FGnT6q4IftLXgo/VE
	 HbG8KC0UgpOyAuRAYkxotl7lbgJ52kjt99DNfXnMhGypdBrwCyp/heE8D2Iz9tj73Rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fa8NTVu9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF67606A6AC;
	Fri,  4 Dec 2026 03:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fa8NTVu9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796353337;
	b=O0pCgpcTt0zuZ6UKoBtPUa5tegUv5HRt6nbpKYL91DuxKAmzlIeEF9GmeTPi2NmvlYi8
	 QkSX15MH0W5LFljFTaQOJYhc48AVOQVdPSehbcPoO+9koeQHA0O98H8VX8uG9b7emGrwg
	 2WgsVEtiF7i1zH+m9zBf+m6z7Dq98Eza0TmyESoaEToJ3FcBgCMuGH6YzuyJCAy1Bs4Pu
	 PqGDct7KqXWbhzjumr2nnzaJhNVTdLrZDY1MTF3Pe5GqbePgaucDBKspyfR2vkAN4C05l
	 6ja9F/RMmK5qAmrG9IaPRiFbUWvWZA6GzEKYejFWbA6pvnrY9Ldg0kwC5GlmTknlxAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796353337;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nyQLtIdMZ13nIOMxAqdW8MopIemXJ4nxrAg3yLHwGIk=;
	b=XB45tVpS0lAS1yW4Dw9IxJqRtFFb+OwdWwMnnnnm7Nk56VmbdB4DGKCeTsy7X/uwA5f4
	 JbbH/jjOU1+7atOAI5vcYdWBxdmGCTkhknZgdzKceel1aSASZ/bZIVU4bchuTvBqV4NR3
	 shRP32TxOTX8rDdTcYY4nKCaTf80SaXiXLBW0pJ7o0DeP8HVTdzfgYE1n8zcacXvPgB+k
	 MSAP7HacnWBbsB2ylWhdS363T2D9mR78DJQy91aQHhwzBZ5jF4M8WBzDPf/KkkN8cOLKp
	 DWil4XzZvtDxABEwq56+V92n8jql+/1dgXmLe3zMVIKdxt2kA01s7rDfCSWUXSJAlcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 50BBC1F00934;
	Fri,  4 Dec 2026 03:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796353337;
	bh=nyQLtIdMZ13nIOMxAqdW8MopIemXJ4nxrAg3yLHwGIk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Fa8NTVu9EkAHeOKQcCHraWpXOoM/3QnNNddLgwRchaHCTZuPEZbDkcFn9pxvo76TA
	 giG8H6qgzhw+nsLeClse3b6WSQxtVyLko1O6/jm2J2bMymAgLPB+rVJjovoL9E8BP7
	 KzbVnPO9feM4rXZBkEGnggXwt7hU1p5WeHdl4R3vSri7/VqXLxT3SsA5Zr2zILJhPK
	 F7CPFW9uu99X9UrBK7DVx4VcaeZemY8yHjrdE23YLSlo5B3ifphh3hNCLLvdjjlnxA
	 cNTPs+8peXdwswvmB+fnL5GHnwQyCfNtUJFmnuZQgC5R6INHY9OmiTFZRVoz/wK6mW
	 2zD2iqQlBOYqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6FB04D8A8;
	Fri,  4 Dec 2026 03:02:14 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 03 Dec 2026 22:02:17 -0500
Subject: [PATCH RFC net v5 05/10] net/iucv: factor out the HiperSockets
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
Message-Id: <20261203-b4-disp-8029c32d-v5-5-0bce531e20d0@proton.me>
References: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me>
In-Reply-To: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me>
To: Paolo Abeni <pabeni@redhat.com>, 
 "David S. Miller" <davem@davemloft.net>, 
 Hidayath Khan <hidayath@linux.ibm.com>, 
 Willem de Bruijn <willemb@google.com>, 
 Alexandra Winter <wintera@linux.ibm.com>, Jakub Kicinski <kuba@kernel.org>, 
 Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nagamani PV <nagamani@linux.ibm.com>, linux-s390@vger.kernel.org, 
 Simon Horman <horms@kernel.org>, Thorsten Winkler <twinkler@linux.ibm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796353333; l=7841;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=PcrTIJldMazOfUB8j3P30dMTt1ZbKbYJOC1wC6hq3Vw=;
 b=WVfnlc4HBZsEJgW3codCl/VvPhAuLC4a2Pme0PuOzBjGHV3BydZKc1qxFwiufUPzOX56jkrvK
 fhZi+ZR5Z0YAskSfXJfFYHM0+znkZxSOYrJe1e+iJodzBkfEY6jE+G9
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
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
v5: no change of its own. The SYN|ACK and SYN|FIN callbacks it touches
carry the test that 1/10 adds.
v4: unchanged, was 4/7.
v4: https://lore.kernel.org/netdev/20261114-b4-disp-fc0634a3-v4-5-f96c506447ce@proton.me/
v3: https://lore.kernel.org/netdev/20261110-b4-disp-2a6b4364-v3-4-35677b68e697@proton.me/

checkpatch asks for a Fixes: tag because of the stable line. There is
none to give: the patch fixes nothing and is marked for stable only so
that 6/10 applies there.

The kernel with 1/10 to 5/10 gives the same result as the one with 1/10
to 4/10 in every test: the 53 default ones and the 28 opt-in ones
(window, strays, connect(), leaks).
---
 net/iucv/af_iucv.c | 155 ++++++++++++++++++++++++++++++++++-------------------
 1 file changed, 99 insertions(+), 56 deletions(-)

diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index 9c4bac738e67..bc60fcaca1b0 100644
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
@@ -2034,18 +2072,14 @@ static int afiucv_hs_callback_syn(struct sock *sk, struct sk_buff *skb)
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
@@ -2056,17 +2090,14 @@ static int afiucv_hs_callback_synack(struct sock *sk, struct sk_buff *skb)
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
@@ -2077,19 +2108,15 @@ static int afiucv_hs_callback_synfin(struct sock *sk, struct sk_buff *skb)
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
@@ -2157,6 +2184,57 @@ static int afiucv_hs_callback_rx(struct sock *sk, struct sk_buff *skb)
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
@@ -2237,42 +2315,7 @@ static int afiucv_hs_rcv(struct sk_buff *skb, struct net_device *dev,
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


