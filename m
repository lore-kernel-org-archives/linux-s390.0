Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755962;
	b=Z2XfUBWCH++9kIVqSro85TTIdDYnPGZfjb6JjOFR02zvUnJcCGr6oceeljfhjin4QeLo
	 mubDPmMDybzFU8xYogZJGirRXscfW5V3J5Xm+pRXJTxotFvxWBrge0THVRvTAkTeaAfZ3
	 YpM7KCRWBWXOhyrSTPSplVnWNh0r7H93247NvjbS8Pq8teCwPD4IP/ZaeweX3VcR3kZkC
	 U96OnWBy/qFRCLVz27YjWTHqoJ2X8EXrwCvqWT382T47N+mCnh0CPeyctpFM76ChKeK1l
	 1E9OnBosJ2jHNx9ZhKnSL0AOxLS663Fw+K438KrRrQn0Zh6XEJuwhkNPIt3IBq7l2Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755962;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CMmDr54xkAxMw748zRz+NZY5G4HVV16QcPsrDGqPLGo=;
	b=aS5ZQvYCVMbfkI2tNivPYnYBSsZBKHhGPcyFyrWALea5l/EZ8kbQYU3vqBVhUBgO1Iwt
	 998/B5po0WLbolcv/orBKRXbIWRd1Bm7WU9QlaYCD30UEN0xuhKZYz3mkbAutn7c50hm0
	 0jc9mfCQZZ8LR25bOfRWFwAN1OYof+mIfUXgD1auA3iiaCjkaoRWRPOJoOvJFm7ot+S1X
	 pqzbp4FWryRVHv0svl4FUymul3anhWz/BkoRcGWROwLRJzVvOEhGWQuxYWK4e+CsIHO92
	 HPrRZG0jtLbsDFp/UhsG1tgG8H4W9beU0ZfrNr9R3A7ySXt6K10HpYmttN4yJoI9kpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrhecrC5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3451360A2604;
	Sun, 20 Dec 2026 08:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrhecrC5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755962;
	b=0U3uQ3roA9l+qicJh7vEXAtibLeXaL81Zsxw5dIjdCgGpyIFs5zd1Li6dnhGvAbjHdG6
	 XeIYM/vRXazx23m8GayfJpI1ZpPvAe7AsnYBw3reV7HJLuNI079ojLXPO2LUAuv0BQbNN
	 cDLDJeUN6waElhUE2w9LsfMQ0RX1m0lmo/gMU066zfPCjDFs4DyHnDfhPWwarWt5GR5sx
	 8FDkUBlERRDT11z9SN6sSsHlbsKeQdwqmKddOosBfGiqNcEdSycB+H0fONb7GjvKAZC42
	 i9RBFGLYk3LUuxpWyI/sKziS1Fwv36xz+qL3FUGpnBwKtkI1YlAVNIJlWcP0kQUrKUg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755962;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CMmDr54xkAxMw748zRz+NZY5G4HVV16QcPsrDGqPLGo=;
	b=KBOUx53IyjJ6jLucSeOullure5m4JYNDe4bDHu+MKfEbHDrA1eiFJSSS1lLQafT3BSrv
	 Mtypt+pXhf4q2HwAkr/IJsZKCG9Wdod2BcS7fLlRmjRMkPSGJC3Y4wDYW0mLDvGChXXXT
	 jR/X4Q4vdQOU4fslD2HNtZHu89eDBHqRo3RiHAkbBEmPZ2dcSPwjMnfCGdodQNWcIVBjn
	 gEY40I3k1cwz1Vcb/xNZmzd4K8FEes1gldqIW0wbrdmOdPB+x9X+XbQOOkT8SVBD051qk
	 4HSNVR/8+UTDacPhZl+kEuhcwa5Ai7egU7cAcVkME3PaU+o922ksavuDF9g9qEBuoSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 237B51F00ACA;
	Sun, 20 Dec 2026 08:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755962;
	bh=CMmDr54xkAxMw748zRz+NZY5G4HVV16QcPsrDGqPLGo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mrhecrC5xSgVWG+oD8I/rvy5gJg1mp0ApSh6ul33A/UC1kSOiqarwfTD+mCjY4Xv3
	 ezJGTZkWoi0fTdZiNVE3H3oNnsLr5UwRQ6Ci2VXiwZ3jDsc71xvCde9TT+d3I+G/WL
	 6t9YIE9UyJAauP1DTcBxX2M7n8IekHrpSxaXtKL4Xo7hpTXCMhkhcZVh4hERT1rFcZ
	 GqVfGy3JoHNpzW9SiwZlP7jI9ffNQ1P7P7kd0Qjf+tsxikrQmi03LInHQ+DOXLJYX1
	 cjbaE1mwEYISPg1geeBDkdBeJeCiJ2cFqMq7AZVeXiCAiBYMw3vAdJvU0SYj8PVAD9
	 phGRFcNgLsirg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B00D55BE1;
	Sun, 20 Dec 2026 08:39:19 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 20 Dec 2026 03:39:24 -0500
Subject: [PATCH RFC net v6 09/10] net/iucv: decrement pendings when a
 pending frame's transmit fails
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
Message-Id: <20261220-b4-disp-d4e86ca3-v6-9-fdf21043a3b3@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755956; l=5881;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=jnAu2xyiO8UCwpFbItjbXE8ed2f5BCzjGOuvGb0PX+g=;
 b=mbjZSno956M3UftgRqU4Xp54I2vDt3wbirBoIGTc5/XF02whRNPPGXkrCNELHL6XROJvvlMdX
 z5R/RmBVhEVCifY775K39AdcXDnIHLSGwiwxgXVPKHrZQv8e+ASqus3
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

When the HiperSockets device keeps a frame for later, qeth reports
TX_NOTIFY_PENDING and af_iucv counts the frame in iucv->pendings:
sendmsg() sends nothing while that count is above zero. Only
TX_NOTIFY_DELAYED_OK takes the count down, so a pending frame that then
fails leaves it up. A connected socket is disconnected by the error
anyway. But a failed SYN leaves the socket IUCV_BOUND: once a later
connect() connects it, sendmsg() returns -EAGAIN, at once or after the
send timeout, or blocks without one, and poll() reports no EPOLLOUT.

Take the count down for the two delayed error notifications as well,
and wake a sender that waits for it, as TX_NOTIFY_DELAYED_OK does. Do
both after the state change, so that a sender woken there finds the
socket already disconnected and sends nothing behind the failed frame.
A pending frame that qeth gives up on when it drains its queues is
reported as TX_NOTIFY_GENERALERROR and is still not counted down.

Fixes: 3881ac441f64 ("af_iucv: add HiperSockets transport")
Fixes: 800c5eb7b5eb ("af_iucv: change net_device handling for HS transport")
Cc: stable@vger.kernel.org # 6.18.x
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
v6:
- once the count reaches zero, the two delayed error notifications wake
  a sender that waits for it, as TX_NOTIFY_DELAYED_OK does. Hidayath
  asked for this [4] after the AI review of v5. v5 took the count down
  with no wake, so such a sender slept until its send timeout or another
  wake-up
- the count goes down after the state change, not before it. In v5 a
  sender that came in between found the socket still connected and
  sent behind the frame that failed (shown below with a delay held
  there)
- the commit message now says that the count-down wakes a sender and
  follows the state change; its first paragraph is shorter
- Hidayath's Tested-by is not carried, since the code changed
v5: https://lore.kernel.org/netdev/20261203-b4-disp-8029c32d-v5-9-0bce531e20d0@proton.me/
AI review of v5 9/10: https://lore.kernel.org/all/sashiko-outbox-250970@kernel.org/

Tested on the emulated setup in the cover letter. The adapter is told
to report a frame as pending and to end it later with completion code
16 or 1, which qeth turns into TX_NOTIFY_DELAYED_UNREACHABLE or
TX_NOTIFY_DELAYED_GENERALERROR.

- The count. The SYN is reported pending, connect() times out, the SYN
  then fails with code 16, and a second connect() connects the socket.
  A byte sent with a 1 s send timeout goes out on v5 and v6. On net,
  and on v6 without the count-down, send() returns -EAGAIN at the
  timeout. No delay is added to the kernel for this one.
- The wake. The SYN is held pending, and a SYN|ACK sent by the test
  connects the socket meanwhile. A sender then waits on the count with
  3000 bytes and a 2 s send timeout, and the SYN fails with code 16. A
  test kernel makes the notification read the socket's state from
  before it connected, the stale read the AI review describes. v6 sends
  well before the timeout. v5, and v6 without the wake, send only when
  the timeout ends. net, and v6 without the count-down, return -EAGAIN.
  This shows the wake on that test kernel only, not on a real
  interleaving.
- The order. A data frame is pending and then fails with code 1, and a
  test kernel holds the notification for 300 ms right after the count
  goes down. On v6 the socket is already disconnected during the hold:
  a sender that was parked returns -ECONNRESET, one that starts during
  the hold -ENOTCONN, and the peer gets nothing. v5 does the same for
  the parked sender, but one that starts during the hold sends its
  record, and the peer reads it without the failed one. With the
  count-down and the wake moved ahead of the state change, v6 does that
  for both senders.
- The filter. v6 with the count-down on every error notification, not
  only on the two delayed ones, takes the count below zero after an
  immediate error on a SYN. When a data frame is pending later, poll()
  then reports EPOLLOUT and the next send() returns before that frame
  completes. v6 reports no EPOLLOUT there, and that send() waits.
- A pending frame that completes with TX_NOTIFY_DELAYED_OK: the parked
  sender is woken and sends after it, on every kernel.

By inspection, not in the tests run for v6: on net, after a failed
pending SYN, sendmsg() on the connected socket returns -EAGAIN at once
when non-blocking and blocks with no send timeout, and poll() reports
no EPOLLOUT. The last sentence of the commit message, on the frames qeth
drains, is by inspection too. v6 gives v5's result in the test of that
case, a device recovery (cover letter), which v5's notes describe.

I can't tell whether a real device reports a SYN as pending and then
fails it. If it does not, the patch changes nothing that can be seen:
a SYN that fails is then never counted, and on a connected socket the
error disconnects it and the count is not read again.

[n]: the references of the cover letter.
---
 net/iucv/af_iucv.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index 60e3f73109f4..4b1bf00cf2cd 100644
--- a/net/iucv/af_iucv.c
+++ b/net/iucv/af_iucv.c
@@ -2744,6 +2744,14 @@ static void afiucv_hs_callback_txnotify(struct sock *sk, enum iucv_tx_notify n)
 			sk->sk_state = IUCV_DISCONN;
 			sk->sk_state_change(sk);
 		}
+		/* Counted when the device reported the frame as pending.
+		 * Taken down after the state change: a sender woken here
+		 * must not send behind the frame that failed.
+		 */
+		if ((n == TX_NOTIFY_DELAYED_UNREACHABLE ||
+		     n == TX_NOTIFY_DELAYED_GENERALERROR) &&
+		    atomic_dec_return(&iucv->pendings) <= 0)
+			iucv_sock_wake_msglim(sk);
 	}
 
 	if (sk->sk_state == IUCV_CLOSING) {

-- 
2.56.1


