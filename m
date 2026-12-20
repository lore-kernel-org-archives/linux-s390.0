Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755960;
	b=YIZQJiR1+pna0V7o6bLVk3MNrf6TGWcCcW9wBCFMW1IlOZtxcUaWDtukZjNPb6iKpotb
	 MnjXgDFqxGKn+xBjFX3l8pxWPE2r7k4FrMhDBiWT5vngA6qwnSU1Qmn3MhfNppuQSLEsB
	 nCVAIKjYxLQmJasH6Y8S0+eWrcuFgaY18LlmVAGuJdOnkyLIBGl3ckBWlOXZfCQa/t0+3
	 WkNwrXL/u9pqnxA0e581Ri6E9nKVTfEEthf80hC1mTObl9Dh0zt2vnc6w/kr10i1VpGX6
	 lp8pHtWBCqn4uFFZw6uLYo6fIIU3KeVJ4bj0lPT8pDhWVbTsSXDbWF/iSDTusJdymSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755960;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N5PfqVddhIKi28BPDKjshpkFCPEuvukqQJ+Qj1h1/2Y=;
	b=jNszEQ5KntqBxvp8C8oKCrB7Ek6Y4yTvR5yPf6iMp+yYjEIM1Vm5jhMS3omw1xXta0bs
	 v3SaYMbRIyxScMMVe/s2U9+ALJdktrINNoN5fPYAuI66CnyxakpCCWtUGpADj7+zE3nmQ
	 GNKu1oR6aKo28goeG+MzxHyqtf6dSr0TzlKrQ6yoLIARDvv8kGP2olJJ/qEg4Rs8eanik
	 rzxPaNFZjtBmoFv1JkzHJI26QTzqzE23QLtaxFMdCiUCuIeOIywr3zeKAhnciCAS+lTla
	 4pV6l1qcCAlsOhTAngQqLAQZrMDaKh+7GIyRB0i8rfBqxvBcgmY0ACFHqxMlN1DnyyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQ81ph7s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2343C606A687;
	Sun, 20 Dec 2026 08:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQ81ph7s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755960;
	b=DKbsIJJ78m8uS4Ry2WG4uxZNWB0Kswf9gUdULY/L34S92q5tuSdZS9mxmCHU9sABZZuz
	 Q3VrjuIwiS+hZ5ICxH9ES+jLT+hg0FyXP2F5EfrGbnTZUS4mVIwmif4z9P4j/8RlQLV7E
	 FeilpzU6q/hcFdRKqggws0b8Kw395PbvQF3zlehxAk8Z+YvoIcy+BkETVFgSMhokYR8RH
	 9PXnlpDRYOX8r6OdA6pD1XJeh37B23jPHAm7Ylyf+i/uPcHUwvnSshTBWSmb7D/4YSv31
	 1o9BHWBK9SGPgElR4ooZfUbIr0iMJ/zTkQUG/w52+q3o5GoWMhiuMQDiaKV2Kpx5D5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755960;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N5PfqVddhIKi28BPDKjshpkFCPEuvukqQJ+Qj1h1/2Y=;
	b=s8wc8o4tPYZ36wAOJ4FeUUKDaHlVn7NBUwqh3aOauWywx2Hjx5zdNRfuPtBVmAkOwd8N
	 HqyqTjWWKPXLucrAnGKOGAYhqPs5wy1LT7onwDV9U+g95CY0kwRrGPsjrx1AFr1gQUnr2
	 Y553TpsrPalcVOWFsA3uItdzopDcT4FuaZTd6x806YzneWjJN5jN9f3Im9p+lNE4izy/f
	 73A2CcjxwfW3Z0MbbtahMUZH6vS5+d4ypqMZRZdaINz5wwz3QQ0/rVNRrQL7o74aBion/
	 8c5FZGkFRWqEdphx0DfNKd9YgaDPIEj3fsmvwroIPwQgUIQ3tVEntxyYd6q6uDjEHnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 863C51F000DC;
	Sun, 20 Dec 2026 08:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755959;
	bh=N5PfqVddhIKi28BPDKjshpkFCPEuvukqQJ+Qj1h1/2Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MQ81ph7sZZHhEryJj4+M8XboduN4ygcwTyBsKgcgZQms/QGc5Pl620/Tu9TIzEESf
	 9ZdxZjwTxOqTS9ysJhVxADV3mdZE0m2wGa88Wscw8NvoRrHIBNxmUdREJDFM8iFesU
	 ibGyCkjRFx7BCIusZpYnRMbeXtAMiwpb8XJjE1TtrJTH0cAPedNbufV/EzeMJy9r1M
	 XsZyLRG5f7d+hwoMtD3KKg6NFulQLyTgRuq8jIFd6qdJBaPmalkn+388a4vLP/gQqk
	 0ltzCTg38JvfQ5CDda/ulVZV949bww1lmtXfGgASgKSEjSg6VjCEiaZ/4Xx+jpRAgX
	 0T3yV+MpTnr3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 143B755BCA;
	Sun, 20 Dec 2026 08:39:18 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 20 Dec 2026 03:39:18 -0500
Subject: [PATCH RFC net v6 03/10] net/iucv: fail sendmsg() with EPIPE once
 sending is shut down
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
Message-Id: <20261220-b4-disp-d4e86ca3-v6-3-fdf21043a3b3@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755956; l=2820;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=CfnMl9lh0pcf4disKURLatNwDztKGpWreSFMj1pUYLE=;
 b=xRPrGg9Hg1RfPLGAMtWGEBCWXmWhSLyTIfily0cn7az+3rT9zmL24M/tuTEDJ9GD0kM8M1RC2
 V2x4mNbYsJMC7VoKlk65Prn2QF2QB7qi7sb0HuU/PmMuuf0rb9lAYCF
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

sendmsg() tests SEND_SHUTDOWN on entry only, then waits for the peer's
window without the socket lock. When sending is shut down during that
wait, by shutdown(SHUT_WR) in another thread or by the peer's quiesce
over z/VM, the wait does not end and the call does not fail: the writer
waits out SO_SNDTIMEO, or, when the window opens first, sends its
record after the socket's SHT and the peer reads data after EOF. With
the peer's FIN in as well it returns -ECONNRESET for a stream its own
socket shut down.

End the wait when sending is shut down and test SEND_SHUTDOWN again
after it, ahead of the sk_state test, so the call fails with -EPIPE as
it does on entry.

Fixes: 0ea920d211e0 ("af_iucv: Return -EAGAIN if iucv msg limit is exceeded")
Cc: stable@vger.kernel.org # 6.18.x
Tested-by: Hidayath Khan <hidayath@linux.ibm.com>
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
v6: no code change; Tested-by from Hidayath [8].
v5: https://lore.kernel.org/netdev/20261203-b4-disp-8029c32d-v5-3-0bce531e20d0@proton.me/
v4: https://lore.kernel.org/netdev/20261114-b4-disp-fc0634a3-v4-3-f96c506447ce@proton.me/
v3: https://lore.kernel.org/netdev/20261110-b4-disp-2a6b4364-v3-2-35677b68e697@proton.me/

It goes before 4/10, which lets sendmsg() wait for send memory without
the socket lock and would otherwise open the same gap a second time.

On Hidayath's z/VM guest, all 125 sends parked on net-next waited out
the send timeout, while v5 returned -EPIPE at once in 595 of 595 cycles;
the LPARs had no miss in 580 [8]. v5's notes (link above) have the tests
of this patch. Its code is the same in v6, and v6 gives v5's result in
v5's default, z/VM and opt-in tests (cover letter).

Not changed, as in v5: a SHT that finds no room in sk_sndbuf does not
go out, so the peer reads no EOF (cover letter, "Not in v6").

[n]: the references of the cover letter.
---
 net/iucv/af_iucv.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index 4e69c7d6e3fb..c955ecd0c522 100644
--- a/net/iucv/af_iucv.c
+++ b/net/iucv/af_iucv.c
@@ -1053,10 +1053,16 @@ static int iucv_sock_sendmsg(struct socket *sock, struct msghdr *msg,
 
 	/* wait if outstanding messages for iucv path has reached */
 	timeo = sock_sndtimeo(sk, noblock);
-	err = iucv_sock_wait(sk, iucv_below_msglim(sk), timeo);
+	err = iucv_sock_wait(sk, iucv_below_msglim(sk) ||
+			     (sk->sk_shutdown & SEND_SHUTDOWN), timeo);
 	if (err)
 		goto fail;
 
+	/* return -EPIPE if sending has been shut down meanwhile */
+	if (sk->sk_shutdown & SEND_SHUTDOWN) {
+		err = -EPIPE;
+		goto fail;
+	}
 	/* return -ECONNRESET if the socket is no longer connected */
 	if (sk->sk_state != IUCV_CONNECTED) {
 		err = -ECONNRESET;

-- 
2.56.1


