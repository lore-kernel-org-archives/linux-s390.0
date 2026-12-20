Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755962;
	b=xT9ezaoj8lvCKAKmCd+vsNF/XjXVdav4e6qeCiYvp88c+2SuYkYEPJF8Dbp5ntPtz8Te
	 2ZR14YOXpezasAsYUb1mpnTC8wJUwAxEEPFN1yJaJlGoLM01KH+x2Cr6fEd3WMUu1AJv/
	 b6N6hFP19Tp+h9eezofhRzBD0zCCLt/1e4gPmtN16/HEhmy54J2DLVZmZztlv1BLHClY8
	 Qwpt+H6BpDue1jlkeufIPrdOa8nS2xKUTrpyjmSYzn62Y3IQezcfVrv/Rr9l+clWY+kb7
	 45Csv1213OGIDxW39x1TbpQ/vgUJlztO7Oof+8MxpDVCbopYWY2n6XW2rLqD87hw5HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755962;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=muqh8+za3DL9r70AdXuCDqeVqvSLQ2TpCpNU7BafVD0=;
	b=IuX5IglZjpVVVSHOPT1aHawpHCeHpH3BfqoKj8qUZtO0LyLJs2VXqpAx8SgZTcVMuzV4
	 oef1Pn6DmicNl6inm7S8kGo8GMkIdcnXI9cF1iM79IgumjR8xbXsYhFuY8mZ1qDZzxkpj
	 OIlr9kMybLr2oLmRNvmVStisXjnyOFdK9V5QifSD37lvrRefr2XqMZwVoMMsrTFUT35zP
	 WWibpgHcl1YdiVAzvPlgiiDoBw/p52OlcJ9sjcqmCG4Yadx3zBv44Sddg+ZZM3frXD0Ee
	 U6ePAKwCooyXcgBdKlAyC9y+0m1hDx2rqhK9I0nNCDXVMDa4Hi74kiXZdyCasJtw0+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEpKQbpp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2EA606A6BE;
	Sun, 20 Dec 2026 08:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEpKQbpp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755961;
	b=29bpaCZgbRHRF/e1kLIZSjMLmx+FjjI0NQdVk22+GfC9IEz+VACoRJuVasq1ZLRKctoT
	 mK+xb+pM1LO35XEpKG526WnwL6HO6blFKn/7rycRN/34/77JWzijFomAcxJ+v/OVF/ZWE
	 Z2Dekca8bMfr6AaIfjwRkzpjX1LhXd+kHjYnGES9hAFz/0lIO/SyPioKN6l6e2gp49ZkN
	 gZfTULpFmdtsY1McNbXFtzFBKQRxjotH9jyltZPxOXwA9ALFdjEcVymPUfuCMhMzZktff
	 r2OVA/5KFr8e/V8mViKegNpAghDVdoTV6LpxaHSPTAY67guMoY8fEH/qIqksed3DgRw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755961;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=muqh8+za3DL9r70AdXuCDqeVqvSLQ2TpCpNU7BafVD0=;
	b=0bh3mERcM8ks5tYDp7R2T+vxlGHSYFGDKQmLMKkNhGI2NXD+6jaBjbbGwx4aZA/je29/
	 cTg4baG4m+9xzzcfMr0b3LujmUn182y3iCtE3PELlI+kywZtrZFRSZbgWxHQQ2DDgk8HS
	 bstNrNKurxieN2J6/Qb+wY4SgpdQl8ynuZjBfukM8qWZWuclOFwg4be+hNhbFzuZIJFTm
	 SP1fmcBvwJq4PXm9qka3BnM8OFcbmfTXl4tjGubOvx2Wj9YL3wGZScNCL8b7RSnXYLyk2
	 BhVUS6pcJlc5klBUyTe9APgWCYtrztB5nc7YvDWtRRqCHd8hGnu0Hzq+s0VQtB0g5Pg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D0EE21F000DB;
	Sun, 20 Dec 2026 08:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755961;
	bh=muqh8+za3DL9r70AdXuCDqeVqvSLQ2TpCpNU7BafVD0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YEpKQbppOFx1P4uzT4n3VlDybZlKsZqHroa4u5GmPCSt133FTXiin6o96McXPwNEK
	 vMGdnIoMmsdNOO0A2uYQva85I3OhkWDthPKL86aZk2KxDSFwYEUR7DDuQ2Qhz0ux2C
	 ums/2JxlVP+0oAi0zt8GN+Qssc4UmUJno19WZtKEpvg2HI+HDdyeYXperLgAhAvMhK
	 KwHW2dPLg9sagGfCYhdfaFtEaYn/jlj6jNepUmua4ziZahrMf0JUqFtccT4oD8dp4T
	 unHccJ5jW0bx94dy+wiMWr8j3DyWqFdgC3AhGGLoNxD5/WMBgR4PBU3Fy5tT3m8hz6
	 i5aPeyBN8QmOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DAFAF55BDA;
	Sun, 20 Dec 2026 08:39:18 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 20 Dec 2026 03:39:22 -0500
Subject: [PATCH RFC net v6 07/10] net/iucv: set RCV_SHUTDOWN under the
 socket spinlock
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
Message-Id: <20261220-b4-disp-d4e86ca3-v6-7-fdf21043a3b3@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755956; l=5008;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=T+mzLARt5k19G9uL4PIBE2RZFi+bTcZgIGRuZnM1ff4=;
 b=Oz/24y93rywkdjCeySs7P1BBPsK9mXk0aE74e+zMyHZrbGyKWfmZxEebFnEJxoWxtT9NBjrbp
 aV4GdjQfC4kB7qyLtEBpia3cuAu9UFc7KYk++yz3qwOkfzLmykdLwDs
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

shutdown(SHUT_RD) sets RCV_SHUTDOWN and purges the receive queue under
lock_sock() alone, and nothing orders that against a HiperSockets data
frame: a frame that tested RCV_SHUTDOWN before the bit was set is
queued after the purge, and recvmsg() returns its data after
shutdown(SHUT_RD) returned.

Since the previous patch such a frame is received under sk_lock.slock,
also while a task owns the socket; one that waited for the owner runs
when it releases the socket, which shutdown() does only after the purge.
On HiperSockets, set the bit and purge under that lock. recvmsg() sets
the same bit under lock_sock() only, when it reads a zero-length record,
which is how the peer's SHT arrives; that write and the frame's test are
marked WRITE_ONCE() and READ_ONCE(), and only a frame the peer sent
after that record can race with it. The z/VM branch is unchanged, less
a line that was commented out.

Without the previous patch this one changes nothing: the frame then
takes no lock that shutdown() could share with it.

Fixes: 82492a355fac ("af_iucv: add shutdown for HS transport")
Reported-by: Hidayath Khan <hidayath@linux.ibm.com>
Closes: https://lore.kernel.org/netdev/b3fea2ca-25ff-42c0-812c-f8cc6bb6667e@linux.ibm.com/
Cc: stable@vger.kernel.org # 6.18.x, with the previous patch only
Tested-by: Hidayath Khan <hidayath@linux.ibm.com>
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
v6: no change; Tested-by from Hidayath [8].
v5: https://lore.kernel.org/netdev/20261203-b4-disp-8029c32d-v5-7-0bce531e20d0@proton.me/
v4: https://lore.kernel.org/netdev/20261114-b4-disp-fc0634a3-v4-7-f96c506447ce@proton.me/
v3: https://lore.kernel.org/netdev/20261110-b4-disp-2a6b4364-v3-6-35677b68e697@proton.me/

This is the first of the two races KCSAN reported on v1 in the mail the
Closes: tag points at: afiucv_hs_callback_rx() against
iucv_sock_shutdown() on sk_shutdown. The second, on hs_dev, is fixed by
1/2 of the two net fixes from 28 Oct [11], which are not in this
series.

On Hidayath's z/VM guest, net-next read data after shutdown(SHUT_RD) in
62 of 354 cycles and v5 in none of 243; on the LPARs v5 read none in
59779 [8]. v5's notes (link above) have the tests of this patch. Its
code is the same in v6, and v6 gives v5's result in v5's default, z/VM
and opt-in tests (cover letter), the shutdown(SHUT_RD) test among them.

The z/VM branch is unchanged; what stays open there is under "Still
open" in the cover letter. The AI review of v5 [5] points out that the
purge now runs under the spinlock: a cost once per shutdown(SHUT_RD),
left as it is.

[n]: the references of the cover letter.
---
 net/iucv/af_iucv.c | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index b21b5c8b4ffc..060d1be15205 100644
--- a/net/iucv/af_iucv.c
+++ b/net/iucv/af_iucv.c
@@ -1520,7 +1520,7 @@ static int iucv_sock_recvmsg(struct socket *sock, struct msghdr *msg,
 	rlen   = skb->len - offset;		/* real length of skb */
 	copied = min_t(unsigned int, rlen, len);
 	if (!rlen)
-		sk->sk_shutdown = sk->sk_shutdown | RCV_SHUTDOWN;
+		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | RCV_SHUTDOWN);
 
 	cskb = skb;
 	if (skb_copy_datagram_msg(cskb, offset, msg, copied)) {
@@ -1722,16 +1722,28 @@ static int iucv_sock_shutdown(struct socket *sock, int how)
 			iucv_send_ctrl(sk, AF_IUCV_FLAG_SHT);
 	}
 
-	sk->sk_shutdown |= how;
-	if (how == RCV_SHUTDOWN || how == SHUTDOWN_MASK) {
-		if ((iucv->transport == AF_IUCV_TRANS_IUCV) &&
-		    iucv->path) {
-			err = pr_iucv->path_quiesce(iucv->path, NULL);
-			if (err)
-				err = -ENOTCONN;
-/*			skb_queue_purge(&sk->sk_receive_queue); */
+	if (iucv->transport == AF_IUCV_TRANS_HIPER) {
+		/* Set the bit and purge under sk_lock.slock: a frame handled
+		 * on arrival tests RCV_SHUTDOWN under it, also while this
+		 * task owns the socket, and one that passed the test would
+		 * be queued after the purge. A frame that waited runs when
+		 * the owner releases the socket, not in between.
+		 */
+		spin_lock_bh(&sk->sk_lock.slock);
+		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | how);
+		if (how == RCV_SHUTDOWN || how == SHUTDOWN_MASK)
+			skb_queue_purge(&sk->sk_receive_queue);
+		spin_unlock_bh(&sk->sk_lock.slock);
+	} else {
+		sk->sk_shutdown |= how;
+		if (how == RCV_SHUTDOWN || how == SHUTDOWN_MASK) {
+			if (iucv->path) {
+				err = pr_iucv->path_quiesce(iucv->path, NULL);
+				if (err)
+					err = -ENOTCONN;
+			}
+			skb_queue_purge(&sk->sk_receive_queue);
 		}
-		skb_queue_purge(&sk->sk_receive_queue);
 	}
 
 	/* Wake up anyone sleeping in poll */
@@ -2272,7 +2284,7 @@ static int afiucv_hs_callback_rx(struct sock *sk, struct sk_buff *skb)
 		return NET_RX_SUCCESS;
 	}
 
-	if (sk->sk_shutdown & RCV_SHUTDOWN) {
+	if (READ_ONCE(sk->sk_shutdown) & RCV_SHUTDOWN) {
 		kfree_skb(skb);
 		return NET_RX_SUCCESS;
 	}

-- 
2.56.1


