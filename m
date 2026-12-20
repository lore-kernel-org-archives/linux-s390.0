Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755959;
	b=cKdAQyo2j0oxcE+fM414JTpROLVKAXKNAAf41YJEq7Y9S/P3E0IP0lTQxpGPoyFsSl3+
	 ig+VUQHtEhjVh749QEQTA/0mZukctyMwomNk3G8IljYAR5HOzlvHFblGHQr8U84b8FOIk
	 2Xo5U5BMv5qU2Ydd4yWIFQshI2DUyylu8/eM+pSwlCaWDTiG6Np21E9qX9+Us/9nLc3gO
	 MSJ9IfeMq1v29N52aFQUYfkDGsvczZ/yk2sPJY9RTElR8D3EdJBlgODrICwvCkf+Zch0Y
	 /x5EFCstFIJA/MKPEFqXvtFaz7g6l0i/j+KA8bBZ3E+fmvvYJ+FF368khLSB4egmV5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755959;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pJwnB9VLO+7sb4s7mstl6E3zvnIgjS9mllDJCNR0DAY=;
	b=jKPdnYQ0RPE+MTNmdmeZ4FsJdS6CYwhoMTZk0yhRqzG8GbO1d05AE2zAQ55hfe8L7MzH
	 wZ7HOExJx8Abo4AQZjjaCLRIyLEWCQyZVmlNhRBbPdnEQZ4mpdvceEEL2uFNn+Yfup55K
	 k+X06QXSGVcWTXWcxpiAHu5eY+hkrEYPDsXLjkiObNi1oatkqP0qHNUJWlEW2lQ0GYKVn
	 VK+MxY+thle29CRAIJ/IgfXRdy17gYZpy4UV2S8/IQ11Sm+hN5j6HyNU3xASCBP7Vw2tF
	 TVj60o4V8IF+Hxv4dPwE8ZN5O+XbLKGWHhUfbEAoMpYzZ8dae3st/mN91E2TXOgm9xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJIzxXki;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA7F606A33A;
	Sun, 20 Dec 2026 08:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJIzxXki
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755959;
	b=yQMBn7f7cDQrT1yJJRgm7KKE2Fm+l6DD7SXmibSoRuN6wUTSAu8D6y8ZwJm8xNyspelo
	 vYLvyf17krDIVGwihiEBfog5SoCPb5/hbmMbdOfRPyWC0AA853xxQXGoajCbbTlF/vjMf
	 o5zs4KkNuxJI+FcLnRFSfaYHsmlkAHWhqjRTQKJYc6KOL8JyamGliGWpkt3x41iRHBtSK
	 TJo/eg4B2BtCm2EUU/BrQvakj5e9JRvf9xBjVXfMEsjIgqhr8ZmvKaidM0O4iAx22FXMk
	 41rghXD0WOCjZzvKT6kFKz0zwDVAbbOqWXK5MaYIjpsFeP0vhwuEf4ZtNIcR7DPIyAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755959;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pJwnB9VLO+7sb4s7mstl6E3zvnIgjS9mllDJCNR0DAY=;
	b=1oUy4tO0RrfjNMSZSJPWr3CL+apIXnIem1+n3yZMAogs8icikOS/XiwnLKUh+IwFL9tv
	 ibWvLCGEPsJNJtSm+0etr5b+WcHGWslZ9TDLyf2k2DillbvE2n6IhV9/1M56MsJFFnu9y
	 HF9knrxCLONpav7eo7ftVFx7UQIrk2J9QFQbNfqXkVTAUeufKMjaFwmjAnIFZZKK6h1uf
	 hGb2Wm7kRLTmxFqEiXscl2Ohmta+/LaZPBzASMfQMio5JMHLlOmIBHq6gZqjbMsjG89bG
	 NpS7fsIsp5ivsOTstMloaOivd4wBzGAhsmavEl60gTdDu3H75CdWSdMF+GgH3mVRYwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 55E591F000DB;
	Sun, 20 Dec 2026 08:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755959;
	bh=pJwnB9VLO+7sb4s7mstl6E3zvnIgjS9mllDJCNR0DAY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fJIzxXkiYUEBMSpr7p+YQchYIQBzrp05hFKJ5HnrXYx3E7GFSfukT3eO1U1voFO+8
	 cFB54oRN2xZcz1qFePEELKtcpo6Tn+v/R+bttAjn1QrDj1KTE+JmMPc7knfGnA0L8j
	 6xShdzPa4b1FLOKfgrvtGqpOnTB24+D2j7ORydP8HI5pO2I6NQ6TB+OsiQdH1GyaLC
	 2gjot225X0u3vnvN05GDxThp+D9NFFizwoT19SByJQ0AOv8uXilCZrJox/sBULALLu
	 1MnBI5+oCFLnG6Vj1aaJjjVpERh8Qu6AC086m/0G2xxf2vtclnMhpa3H8GeFPVFL+6
	 us7Iln3linIxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D76E155BC6;
	Sun, 20 Dec 2026 08:39:17 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 20 Dec 2026 03:39:17 -0500
Subject: [PATCH RFC net v6 02/10] net/iucv: do not clear SEND_SHUTDOWN to
 send a control frame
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
Message-Id: <20261220-b4-disp-d4e86ca3-v6-2-fdf21043a3b3@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755956; l=3704;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=Ql2gkYoU9lK6joh9fjwEUkw2s+0k0Ckh38xMpivBT5A=;
 b=7KoTviwgMS3bMy+bb3OmFYeFaOHiUK0FXDUNvQXKe37f5Qhb77+SvjpBtmUA0HYMQcaf2DXMW
 Y5VEEbdNspCBeo5KrJs6Y9HeFUDr4oH3oERpvs26RMrP9BDZq44yXwz
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

iucv_send_ctrl() allocates with sock_alloc_send_skb(), which fails once
SEND_SHUTDOWN is set, so it clears the bit first and writes a copy of
sk_shutdown back afterwards. recvmsg() calls it for a window update and
the NETDEV_GOING_DOWN notifier for a FIN, both without the socket lock.
On a socket that has shut down sending:

- A shutdown(SHUT_RD) done in between is undone when the copy is
  written back: the call returned 0 and the socket still receives.
- sendmsg() can find SEND_SHUTDOWN clear and send data after the SHT of
  a shutdown(SHUT_WR) that already returned.

Allocate the control frame with sock_wmalloc() behind the test of
sk_sndbuf that sock_alloc_send_skb() makes, and leave sk_shutdown alone.

Fixes: 4e0ad3221691 ("Subject: [PATCH] af_iucv: enable control sends in case of SEND_SHUTDOWN")
Closes: https://lore.kernel.org/all/sashiko-outbox-210385@kernel.org/
Cc: stable@vger.kernel.org # 6.18.x
Tested-by: Hidayath Khan <hidayath@linux.ibm.com>
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
v6: no code change. A Closes: tag for the AI review of v3 3/7, which
pointed at the clear of SEND_SHUTDOWN that this patch removes, and
Tested-by from Hidayath [8].
v5: https://lore.kernel.org/netdev/20261203-b4-disp-8029c32d-v5-2-0bce531e20d0@proton.me/
v4: https://lore.kernel.org/netdev/20261114-b4-disp-fc0634a3-v4-2-f96c506447ce@proton.me/
AI review of v3 3/7: https://lore.kernel.org/all/sashiko-outbox-210385@kernel.org/

It goes ahead of 3/10 and 4/10: the check 3/10 adds and the wait 4/10
moves out of the socket lock both rely on the bit staying set.

v5's notes (link above) have the tests of this patch. Its code is the
same in v6, and v6 gives v5's result in v5's default, z/VM and opt-in
tests (cover letter). Hidayath's sk_shutdown test lost the bit on
net-next in 3123 of 34194 cycles on a z/VM guest. With the whole of v5
it lost none: none in 68045 cycles there and none in 44592 on the LPARs
[8].

By inspection, as in v5: the second item of the commit message, a send()
after the SHT of a shutdown(SHUT_WR) that already returned.

[n]: the references of the cover letter.
---
 net/iucv/af_iucv.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index 0c69fd661431..4e69c7d6e3fb 100644
--- a/net/iucv/af_iucv.c
+++ b/net/iucv/af_iucv.c
@@ -380,26 +380,25 @@ static void iucv_sever_path(struct sock *sk, int with_user_data)
 static int iucv_send_ctrl(struct sock *sk, u8 flags)
 {
 	struct iucv_sock *iucv = iucv_sk(sk);
-	int err = 0;
 	int blen;
 	struct sk_buff *skb;
-	u8 shutdown = 0;
 
 	blen = sizeof(struct af_iucv_trans_hdr) +
 	       LL_RESERVED_SPACE(iucv->hs_dev);
-	if (sk->sk_shutdown & SEND_SHUTDOWN) {
-		/* controlling flags should be sent anyway */
-		shutdown = sk->sk_shutdown;
-		sk->sk_shutdown &= RCV_SHUTDOWN;
-	}
-	skb = sock_alloc_send_skb(sk, blen, 1, &err);
-	if (skb) {
-		skb_reserve(skb, blen);
-		err = afiucv_hs_send(NULL, sk, skb, flags);
+	/* Control frames go out after a shutdown too, so this is not
+	 * sock_alloc_send_skb(), which fails on SEND_SHUTDOWN. sk_shutdown is
+	 * left alone: it is read without the socket lock, and not every
+	 * caller here holds it.
+	 */
+	if (sk_wmem_alloc_get(sk) >= READ_ONCE(sk->sk_sndbuf)) {
+		sk_set_bit(SOCKWQ_ASYNC_NOSPACE, sk);
+		return -EAGAIN;
 	}
-	if (shutdown)
-		sk->sk_shutdown = shutdown;
-	return err;
+	skb = sock_wmalloc(sk, blen, 1, sk->sk_allocation);
+	if (!skb)
+		return -ENOBUFS;
+	skb_reserve(skb, blen);
+	return afiucv_hs_send(NULL, sk, skb, flags);
 }
 
 /**

-- 
2.56.1


