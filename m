Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796353338;
	b=4pW+Kco8iHDXBeV5Fg3QXe+1Pai1WfM9ufMpjLP1MxbUF524z4Vq5b27xP6C/8NN/Lot
	 gVP5bGrR4V0SF53nqZllcVPXCKRuxr8kyVmGv01wlsDkPmsNes+/VGMpzDcXHloOchxbm
	 VA62nugsE9H/GH2U5N1VKbVoJ588JXWR+HfML4gBCqpWt/hfePwK/3BBwkCqWKfsQqV08
	 Ao8HDrNXR32RyG8nKcd6Vwly8wEF/EOx+HJUANwU37mINPlVc/pDeFRzdzXN77GcxexXG
	 oL64bw8lZdsbbVO6yDVFeIXj+gJhUqawJQs7R/sbmxEAoRXaFHDATI569iMvHh+H7xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353338;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dbjKGJbbxoq7ogRgPhwDxXFWoYwgdl31zoBFltSUSBY=;
	b=effqT3SWLoMzFhNkvpYZmUkir8eo6WoAlQF9jC+IB1Fk7Bo6h/bA9Vzutf/QyWAOqJ1f
	 yr0KcvE1PA2K2RoY8MvTZuq3T2+YbjLbSeGLjFt/A7CvloqDk0bZTF43yyYsL6rZ8KPkd
	 4WKnoT2MyDtSgVnG1FEjHDfVmv4/YswO+9FEEj9sRD+sY02SOVhAH2UffKFkFrHi/QIYd
	 /8mnJUo+/Ujq729UDMmI/Vsk1doWNHxctps0zyMXdSLRXUobU84x0/sHCaxY8B6vLQyPz
	 to1rIoDvM8RHhJntm+kNc7dDY67KWxKJ8rudujbA6gyEcisB9SCw5YKS2xzGTS9LOjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Brig4QhT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DAC606A6BC;
	Fri,  4 Dec 2026 03:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Brig4QhT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796353338;
	b=qWqrUJmnCDLrW/YP9KJRt6rB0csMddT+dGa8Bc51j3efXG5v3VwEawdV9j6P5iz8hrpY
	 g1vPdgAbwEuMrshXK5f8Q08X6Dn1Qp9Ekvtccqg+FqxiQjcrwJLPb1wz9qXCsi0PkEypp
	 e1AOSN0wjBcbErrX7FrvFGFWPUC/6qnTCw3KxaL1hHHFoB/vjIsDaPQSB8pQd8wHVnu+M
	 wsvNbDBo8ibUs4r/slWa1orcfevyq6LGeJ4hl9x3IPt1fSPXBmRFUngJ/41K3OjcE6bmN
	 HXoa2VdO31YRZdUDFze5wPvKru0klQnbUwGBtjrphaPH65na9+R9Q0+98Q1ZHJRDa1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796353338;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dbjKGJbbxoq7ogRgPhwDxXFWoYwgdl31zoBFltSUSBY=;
	b=wvT1uCb04TKT9UMiVDiWx2y9FoikgN7ntIoh8FDQFqbz7hBs2r7++AZgv0xDruURl0QF
	 0sH0wni0qykVlzzx45YKzlIyJ9SlsYKDqoIiOE4/W28oCB4Wp0J1yGVAXRTFY7JtrLJvi
	 a2l3TjhQXGTF5oABVYseWqH5NZ8k8i7TaJ1IbWEsQqla0ndvG32EZsvoBrGDm+XNF+iOX
	 uaYxF9oyMuUeXGgTAq5uwJgSDYSafqNEGoT3E+3UdyrfOf96WbqSWslr/xzMcYmR1VeYj
	 ECL2pqdNtGuYshkXivqUQynwQKTipXEKMJ4a0k8+GXtBRvrFhiSoc2uSWP7MTGtopJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DD1D1F00935;
	Fri,  4 Dec 2026 03:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796353338;
	bh=dbjKGJbbxoq7ogRgPhwDxXFWoYwgdl31zoBFltSUSBY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Brig4QhTRsI5UpV1B/AJo3mtbZbHo7f1q4pP/Q4dfqxfklm0CeKMRJzoIJTf9+hS/
	 Af3MdT/3Mut0vPUfUATlQoX7RgQ/Cy8vW0tN8nWIEGr5xBocXMg4x6eidIMmDuKiRL
	 O51NdKNvg2YWPoiwUmX2H7SiD352hHjDyRb1VdfncOicgLW0VqlEmg8v/yXCwqYrIu
	 F0pSqnUQo905QAOGQoaZjBgwDqiO1OeQVGNdLbBvZrCqZzE6zH4sKR5urFJWIWyyM7
	 ZVOSEoRMcwE+UJwYKg6ADZRwJUbW45MGAQFTvnV/PZg6oTBgktafcN9gYjVDdFl3r7
	 99GKNr5oacFdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4193B4D8B0;
	Fri,  4 Dec 2026 03:02:15 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 03 Dec 2026 22:02:19 -0500
Subject: [PATCH RFC net v5 07/10] net/iucv: set RCV_SHUTDOWN under the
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
Message-Id: <20261203-b4-disp-8029c32d-v5-7-0bce531e20d0@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796353333; l=5941;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=LrVdv1mUA5ObT0o3K+Hn7WRvVZylHvgFqT8+g1zTj5s=;
 b=ptjNE6dD9tpASam3auqdLDrQ8NrfW0dygWqHkd1IvW/cdAal9UzQK1dH5dLBikQsgcxUI9RIm
 o7h2RLEfV9sBWTY5/fGm1gxlkzPQj6yNzL+arecHhwnxQRoOcejdTa9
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
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
v5: unchanged. The counts below are from a run of v5. One more test:
with no udelay() added to the kernel, and with the adapter interruption
delayed by 20 to 200 us and taken on a CPU picked at random, the
shutdown(SHUT_RD) test read data after the shutdown once in 800 cycles
on v1, once in 1600 with 1/10 to 6/10 of v5, and in none of 1600 with
the series.
v4: the commit message no longer says that iucv_send_ctrl() clears and
restores SEND_SHUTDOWN in this byte; since 2/10 it does not. No code
change.
v4: https://lore.kernel.org/netdev/20261114-b4-disp-fc0634a3-v4-7-f96c506447ce@proton.me/
v3: https://lore.kernel.org/netdev/20261110-b4-disp-2a6b4364-v3-6-35677b68e697@proton.me/

This is the first of the two races KCSAN reported on v1 in the mail
the Closes: tag points at: afiucv_hs_callback_rx() against
iucv_sock_shutdown() on sk_shutdown. The second race there, on hs_dev,
is fixed by 1/2 of the two fixes posted for net on 28 Oct ([3] in the
cover letter), which are not in this series.

In the emulated setup, 200 cycles a run and four runs a kernel (QEMU's
default slice and three seeded short ones): net and the kernels with
1/10, with 1/10 and 2/10, with 1/10 to 3/10 and with 1/10 to 4/10 read
data after shutdown(SHUT_RD) in 0 to 8 cycles of a run, 58 of 4000 in
all. The series reads none. Nor does the series minus this spinlock:
since 6/10, only a frame that takes sk_lock.slock between shutdown()'s
lock_sock() and its write gets through, and none of these runs had one;
the run with 1/10 to 6/10 and the interruption delayed, above, had one
in 1600 cycles. With udelay(50) added after lock_sock() in shutdown()
and after the frame's test, the series minus this spinlock reads late
data in 5 to 18 of 200 cycles and the series in none.

On the hardware, Hidayath could not hit that race with v1 either, and
KCSAN cannot show it closed: shutdown()'s write is now WRITE_ONCE(),
which the readers that take no lock need, and that alone silences the
report. IOW, what shows the spinlock at work is the udelay() kernels
above and that one late read in 1600 cycles.

The z/VM branch is unchanged; what is open there is under "Still open"
in the cover letter.
---
 net/iucv/af_iucv.c | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
index bf97b8c62eb2..b9eecebbdff1 100644
--- a/net/iucv/af_iucv.c
+++ b/net/iucv/af_iucv.c
@@ -1513,7 +1513,7 @@ static int iucv_sock_recvmsg(struct socket *sock, struct msghdr *msg,
 	rlen   = skb->len - offset;		/* real length of skb */
 	copied = min_t(unsigned int, rlen, len);
 	if (!rlen)
-		sk->sk_shutdown = sk->sk_shutdown | RCV_SHUTDOWN;
+		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | RCV_SHUTDOWN);
 
 	cskb = skb;
 	if (skb_copy_datagram_msg(cskb, offset, msg, copied)) {
@@ -1715,16 +1715,28 @@ static int iucv_sock_shutdown(struct socket *sock, int how)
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
@@ -2265,7 +2277,7 @@ static int afiucv_hs_callback_rx(struct sock *sk, struct sk_buff *skb)
 		return NET_RX_SUCCESS;
 	}
 
-	if (sk->sk_shutdown & RCV_SHUTDOWN) {
+	if (READ_ONCE(sk->sk_shutdown) & RCV_SHUTDOWN) {
 		kfree_skb(skb);
 		return NET_RX_SUCCESS;
 	}

-- 
2.56.1


