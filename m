Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363530;
	b=gN0bmK7NjBYCjba5yxhSLZNAgc11+/H4rPqp8wRDJ1LTPKp59cvs2DDd3U5D0mBJoqJh
	 lM+xreCfIt8wtToNZHV69ze0QW83BbYKgEILFF+dGhR41LWALtEGDMuok5ZQZwqdhwrR4
	 5HSN/n1oVSEOMmt2KGyIkWO2S7tP20+B9fBSMT6hpYP4pMlu9Mh8CYwooo9w+Q6qwSrEj
	 g3fd7mFLk+jrAdJQoKRBRCeVRF/JUd/mLon6a1CVOwp9LgUnGxjbXM2nzulxeF9D6OhgT
	 IaxER9KX2AuOyQTjY3GGmoeMolMdk9vk2gLxnuidR+xz9JWqApcIuqTkX0RinlCAYdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aIFVGm6gLy3z2oFlin6aT/5lSnhK6n3May9RAynEL7I=;
	b=Jp/K/lVKbcZ4o/Fq1qerf1qrKmZwGlwh/34agIj6uxBw1ZkhLnFz7hS/AuKXDkJCeem4
	 gBC1Y9ywniaFYZr7s6Ppj6wJx09WAPOWWSQFmhE20ddNdGgxD/RE2QmzbltQn9qfIwuap
	 MBuOD6Xd7GjygninwF6BB82hDGFTvR+EKZm68sbAOePicgAeaQ37BCz+ENhoBmhrWtmhw
	 NkTP8hqaN3sm0jWrMvvjYwIGhJXsjZugQ0RAkE5W7Kpsh81YcEESsXyEZRe28QfeD0Gg0
	 ovoouhGPvlkqMVHXbd+Bd5lS5DfygK6D//bFA+VqYBLCcP92HqQeC4OjoTuerp6rmZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WLGtdy9I;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F1C606A32D
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 05:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F1C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WLGtdy9I
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so84211eec.0
        for <linux-s390@vger.kernel.org>; Thu, 03 Dec 2026 21:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363529; x=1796968329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIFVGm6gLy3z2oFlin6aT/5lSnhK6n3May9RAynEL7I=;
        b=WLGtdy9II6XHcaiXTiFaqNmB7SKlQEekvMGpRzejk23nW+WE4xHfv2P0EBMwZD2Gni
         6Q6m6nHre6WKiyWLQ9uG6OoC9NuJCPi6Y8ZvHvs3D8X+D4C4kiA9FEedYqnDOptqvuem
         EBXeiMpesohgQtywEBXBvC6oU+0jroa51wGyXjaUmK/ddaLHPK4xvBCjkD9rdJwr5w6T
         6dzZTHQCw0ZiXqF++Iq5zf0J5DQE21V1djcnN52zUC46JFgZlvxDY+Jxi//1+/bAbxfx
         G1DpS1qVVp6nhpV5LL2jfrXttZb/ia9hjOOjN14kIrgy4I+TaLNAsUxbGZZdpcPcR9VT
         dmRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363529; x=1796968329;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIFVGm6gLy3z2oFlin6aT/5lSnhK6n3May9RAynEL7I=;
        b=bMbWegnAckKm52s8h1Ddyu0EtdBrA0FXvsaeYNVkZGEOLscT19FJQZyT0XNDgtkD06
         8dVndZgnCggxMQCpu96Zds+n3uFf0fCJJpsJTuHKfK65clM5KNjIIk7G4TdW0jCh6qbL
         TQ3haxAL9R6P29ba1PKvcQOVXiSESP8D+ilMjPvuFrr1fmQHMGf/zMhTp22xI24lMJwD
         x/uCYOYM5L5KU3D7EhHvwdS4KhtoUA5oQRxremyZc1SaW6s6INQCMWCyAJzOKGS0eTus
         drz0ouNXEooIwaWpyBRjH8eVvNcpNby5qwfjbb2k0uTtaOPEOMl6eESF88QguebPflnk
         asUA==
X-Forwarded-Encrypted: i=1; AL+hErGX+HIak7Ijc19gLg5nfGFXBQnYgwbP9jGVYIwSyCkvRbbG/Yj7mB3lYlzdsuKw2gXEdytUSKRwXD3T@vger.kernel.org
X-Gm-Message-State: APuU4Z8rdZWxogvBpzv+BI9Xyd0trPCbft8IVJacbaPmat1hSmW8CO/H
	ZKehCaBdUOIYdSS52sctUdtFp9Isyg7AO3CyQRoQIdAbzH2WxPDXgEjZMb9Cg4LhsfQ=
X-Gm-Gg: AZFdTZdJDQ6x6so9UiUzI+8jNet4AsXgoHVfeZspMiYaYY3yUFvKV0tHjhBxyewE5cQ
	AiH83WUStvF+BSDwKM6YM+7WQv/Yi7/o2I1XBzsoHIWjVQW2lG2G20zPTtfG2SBBwtmkvsy+cGL
	Ga/0MpULJS8Ftp/bvaio4OpwCqgN5K5arAKeoEfP/VP4x63kVRdATsAA8Ct8RaqZshvAjfTKUAZ
	Iejw0oYc4xds9WISFFyE7I1GT/GbwAD4fmOSa5bbA6Jat/ZZgWBy5m/m1x2s4Funvd4PDPke6Od
	Sgrd5vQDlfLrTHVt/kou2eAYP7BQOFa+SsbiIx1p2lBcHYzJ0oy8Sl9/YIMU3Bk2JdMA6OfcHG/
	gMCzI8Dg0MaYbuuMTbcRDqTKmIvgi6TUOfqPthY81e2YgihsnKzQSFDf1lcRCnQHPX8i8POnAVd
	T2KxaPkymJ/t/opq/+acrXcvfeuk2Is+HKwNUWAV94iutoTG5+uQgmAHxz8SvvnYuBh2If40CMx
	UdJU0cD28x54A/P/+Oc0VfV41nU6inMFaUk7MygoXUqmdKz7p2QPHUayKfnuB08OJwgcNbS7Bu5
	Lpx9SuPj6szSzHiHA9USE4InaLKdz8DgVLt+dFXmzM1BLi58sUfD5XhQCg==
X-Received: by 2002:a05:693c:60c6:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-387521e2745mr1194265eec.31.1796363528655;
        Thu, 03 Dec 2026 21:52:08 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm3716077eec.1.2026.12.03.21.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:52:08 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: "D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>,
	Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	syzbot+621fd56ba002faba6392@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH net v2] net/smc: close non-accepted sockets without holding the listen lock
Date: Fri,  4 Dec 2026 05:51:58 +0000
Message-ID: <20261204055158.1897592-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

syzbot reports a possible deadlock when a listening SMC socket is
closed:

  WARNING: possible circular locking dependency detected
  ...
  is trying to acquire lock:
  ((work_completion)(&new_smc->smc_listen_work)), at: __flush_work
  but task is already holding lock:
  (sk_lock-AF_SMC/1), at: smc_release+0x3a5/0x620 net/smc/af_smc.c:353
  ...
  -> #1 (sk_lock-AF_SMC/1):
         lock_sock_nested+0x41/0xf0 net/core/sock.c:3909
         smc_listen_out+0xf2/0x4b0 net/smc/af_smc.c:1941
         ...
         smc_listen_work+0x445/0x5040 net/smc/af_smc.c:2595
  -> #0 ((work_completion)(&new_smc->smc_listen_work)):
         ...
         cancel_work_sync+0xcc/0xf0 kernel/workqueue.c:4795
         smc_clcsock_release+0x5f/0xe0 net/smc/smc_close.c:29
         __smc_release+0x5c2/0x880 net/smc/af_smc.c:318
         smc_close_non_accepted+0xda/0x200 net/smc/af_smc.c:1871
         smc_close_cleanup_listen net/smc/smc_close.c:45 [inline]
         smc_close_active+0x4ff/0x11a0 net/smc/smc_close.c:228
         __smc_release+0x634/0x880 net/smc/af_smc.c:294
         smc_release+0x1fc/0x620 net/smc/af_smc.c:361

smc_close_active() closes the sockets left on the accept queue of a
listening socket with smc_close_cleanup_listen() while it holds the lock
of the listening socket. Closing such a socket ends in
smc_clcsock_release(), which waits for the socket's smc_listen_work
with cancel_work_sync(). smc_listen_work() takes the lock of the
listening socket in smc_listen_out(). Commit fd57770dd198 ("net/smc: wait
for pending work before clcsock release_sock") added the
cancel_work_sync(). Because smc_listen_work() holds the lock of the new
socket, that commit made __smc_release() drop the socket's own lock
before smc_clcsock_release(). smc_close_cleanup_listen() still calls it
with the lock of the listening socket held.

A socket on the accept queue has already passed that point:
smc_listen_out() puts it on the queue under the listen lock and does not
take that lock again. So this does not deadlock today, but lockdep
cannot tell the listen works apart and reports the dependency on every
such close.

Close the non-accepted sockets after the listen lock is released,
together with the flush of tcp_listen_work that is already done there,
and take the lock again afterwards.

smc_close_cleanup_listen() then walks the accept queue and updates
sk_ack_backlog of the listening socket without the listen lock. The
list is protected by accept_q_lock in smc_accept_enqueue() and
smc_accept_unlink(), but sk_acceptq_added() and sk_acceptq_removed()
rely on the listen lock, and smc_accept_dequeue() walks the list
without accept_q_lock. This is safe because nothing else adds to or
removes from the queue at this point:

- Nothing is added. smc_close_active() has set the listening socket to
  SMC_CLOSED under the listen lock, and smc_listen_out() checks the
  state under the listen lock and closes a new socket itself instead
  of queueing it.

- Nothing is removed by accept(). The SMC_LISTEN case of
  smc_close_active() is only reached from smc_release(), after the
  last file reference is gone: smc_shutdown() returns -ENOTCONN for a
  socket in SMC_LISTEN, and the other caller of __smc_release(),
  smc_close_non_accepted(), only closes sockets created for incoming
  connections, which are never in SMC_LISTEN. So accept() and poll()
  cannot run on the listening socket any more.

smc_listen_out() has checked the state under the lock since
commit 185a4caeecab ("net/smc: fix TOCTOU race between
smc_listen_out() and listener close"). A backport needs that commit
as well: without it, smc_listen_out() can queue a new socket after
the listening socket is closed, and that would race with the
unlocked walk.

Fixes: fd57770dd198 ("net/smc: wait for pending work before clcsock release_sock")
Reported-by: syzbot+621fd56ba002faba6392@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=621fd56ba002faba6392
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
v2:
- changelog only, the code is unchanged: say why the accept queue
  and sk_ack_backlog can be emptied without the listen lock, why
  shutdown() cannot reach this path, and that a backport needs
  185a4caeecab (Mahanta Jambigi)
v1: https://lore.kernel.org/all/20261202175908.4136866-1-zhangjiayi1014@gmail.com/

Tested with the syzbot C reproducer and the kernel config of the
report, 5 QEMU instances of 10 minutes each: without the patch all 5
report the lockdep splat; with the patch none of the 5 reports anything.
The net selftests were not run.

Mahanta Jambigi's series "net/smc: keep clcsock until socket release"
(net-next v3, posted 2026-12-01) adds a comment to
smc_accept_dequeue() saying that the child and listener locks are held.
With this patch that is no longer true on the cleanup path from
smc_close_active(); Mahanta will adjust that comment in the series.
The two do not conflict textually.

AI tools assisted with the analysis, the code and the changelog.

 net/smc/smc_close.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/smc/smc_close.c b/net/smc/smc_close.c
index 736abfb..2c98b77 100644
--- a/net/smc/smc_close.c
+++ b/net/smc/smc_close.c
@@ -225,9 +225,9 @@ again:
 			write_unlock_bh(&smc->clcsock->sk->sk_callback_lock);
 			rc = kernel_sock_shutdown(smc->clcsock, SHUT_RDWR);
 		}
-		smc_close_cleanup_listen(sk);
 		release_sock(sk);
 		flush_work(&smc->tcp_listen_work);
+		smc_close_cleanup_listen(sk);
 		lock_sock(sk);
 		break;
 	case SMC_ACTIVE:
-- 
2.53.0

