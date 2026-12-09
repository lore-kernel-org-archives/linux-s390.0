Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802836;
	b=dGsE25bWAVzhGMM2ptpjqrhijL13xOFnsHJab0inNr7GTduYs0QloHCEP/VTd0Mfor2y
	 VO7q6BmX1Ka7gZUiUO5QjiCodQ/Gg9kkzXEZ1rxUE1hz5Il0n8GeMhbTRjyjNGaCG0Gol
	 NBLPSRIaHzfMFaNI+6r/GC6tpWoAbQuuuJie6ef3vzrFD7qqYgSC6pLwmNnduMF7V7oWn
	 1Tg8lxoQD9ggCOzjrFpEH4paYsYLGIutbAj/ZKMTVu/BqUxxTlWoFJd3ses1swZZtV49r
	 /eeRJpjkS/lySvjaZeMp2loyhBuMFha3fryM1XpWzyJSpj3lBcNG4+xmnLWuaWLQ+HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 Message-ID:Date:Subject:From:To:Cc:Content-Type;
	bh=yYMbBD6o9dgI/xKNELtD/+pTftRpmoq3+sasjF7KzK0=;
	b=pTwLBvMeUSvufkPkcqAGm5B6roLBwHvCTqsaN4BHSHmFhXouuQyIq9zqzBgfB9Lny8dp
	 HNTJTR+FUSnv30fpZ+S1NvmwMn9F1sjdNabgDB6p+HyEIryVNTH5p4lfah3EthPMwpxxp
	 +0VlNtMKixNHFvSrjaJCXUIPILtpnmzEtXvVgt1UbRTyUxquircLs9zznqKRTHB/x3dUJ
	 rLGRGBkpi0yB2KUWmjLM4jxSuGE8Z8H7wiXcKa1yYlJ/oi+I+aR/nDjtMSpetnBDUC5jJ
	 K1jnOdhvXlbB1IDm3QLthC1c6IwpsF/tBW2Gp/PjltELTHYqyGymU1RqhWRh1fo2ZXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aOz/1UFL";
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83218606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 07:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83218606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOz/1UFL
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4c89a0f0972so291955fac.3
        for <linux-s390@vger.kernel.org>; Tue, 08 Dec 2026 23:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802835; x=1797407635; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yYMbBD6o9dgI/xKNELtD/+pTftRpmoq3+sasjF7KzK0=;
        b=aOz/1UFL3miNIdDxMSMD/bFXq9g0Ii5r61Zqg53l77hPWTH3KbqQFLOt8nkG/kw9I3
         U7T4/CVeaMsyjFRsLfZ6rkqT/u4X39vQiQqQ77188VH1DdK7e/s3iNPftz6IM+rGtxRW
         YGau1Xn95mAUHuaIV2z7tMYg/HvcBs539TTwZwkee/1EnoayIsID6/d6wXnisD3x+m6p
         V9DoEVNE1LVHWxXYP1vwI0+W2TMTAV6QYPr7GshtoSzTn+XSJqwQzmtOQNLFmXNKTMWp
         uYUAA4Rv3RG1CwTyvggUehpjO+m9uwiIujvEldGG4wYEmYihTQdM3PgTtq+SWVRTIsGd
         tXKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802835; x=1797407635;
        h=content-type:cc:to:from:subject:date:message-id:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yYMbBD6o9dgI/xKNELtD/+pTftRpmoq3+sasjF7KzK0=;
        b=ZEE7ywU36OKD9VKiRReYYDxATi+5z+1ebioZu3/AfhNWvLdEMcYl7mGWwCKOAxnsJa
         ZUzPd503EGD85NOqQDysgytH2tIjdpECvMNQLVa1eavSwWtqIqKxIm1omd/ikwf0IME5
         9HF2LgLg3HtpvnPUgg5/ERBPkaCnYr9Yq9HJrehM8F4kMpCxg4gRGbSFR8k0eWZ9hxo1
         Y6T3ryOkxSgGWnPIy78SLb6cxG5Ak8t4L44HS/IBWCMcW8/V4eV2bVpKVUp0bk4Hpr6I
         8RQ+VEP43ThWi9NRywvcYGPbKgVuCKEYkcxqEbc48zRrk57oyvV90EQ9dpLXyKJfdAdh
         Aolw==
X-Forwarded-Encrypted: i=1; AL+hErHA+a3Dma7vBjZhHwLOKuosmP9z60i0d7IHPIngvdvEmzFU++lV2O0UdEk3lfhYRsm9j87XgYTDECbC@vger.kernel.org
X-Gm-Message-State: AB4q+uFsjdHwxB4qTxjODwZy7DAnVVj97QQ8oFWIkq31fvJSg+HnLePi
	zx8DwdgyGoLEUvrp7I/QDsw90r2mfkJbpJIePoIdP+Z/aUWblo93WJCPARV+XlBh/s4CNtfHoOG
	jts4=
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6870:b2ea:b0:49e:59ea:71f3 with SMTP id
 586e51a60fabf-4f514c65531mr1052991fac.40.1796802835254; Tue, 08 Dec 2026
 23:53:55 -0800 (PST)
Message-ID: <autogen-java-8fd83f72-7f69-4fc7-939c-834f4481f127@google.com>
Date: Wed, 09 Dec 2026 07:53:55 +0000
Subject: Re: [PATCH net v6] net/smc: serialize clcsock release against CDC
 receive path
From: Qican Ma <goonsomeway@gmail.com>
To: sashiko-bot@kernel.org
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com, 
	sidraya@linux.ibm.com, mjambigi@linux.ibm.com, tonylu@linux.alibaba.com, 
	guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com, 
	linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Hi,

Thank you for the careful review. The re-queue window you describe is
real, and the code facts are accurate: smc_cdc_msg_validate() neither
checks conn->freed nor holds bh_lock_sock(&smc->sk), and
smc_lgr_unregister_conn() runs after the cancel_work_sync() inside
smc_conn_free(), so the connection remains discoverable throughout the
cancel.

I would argue, however, that this is exactly the pre-existing deadlock
pattern the commit message already disclaims, rather than a regression
introduced by this patch:

" The pre-existing deadlock pattern in the remaining smc_conn_free()
   callers is unchanged by this patch and deserves its own fix."

In unpatched mainline, every smc_conn_free() caller (smc_close.c:159,
smc_close.c:171, smc_close.c:454, af_smc.c:1020) runs cancel_work_sync()
while holding lock_sock(), and a peer can re-queue abort_work through
the failover validation path at any time while the connection is still
registered. The resulting lock_sock()-vs-cancel_work_sync() deadlock
exists identically with or without this patch; nothing in v5/v6 widens
that window.

The scope of the cancel added in __smc_release() is narrower and
specific: v4 moved smc_conn_free() ahead of the clcsock release, which
removed the lock-drop window that previously allowed an *already
queued* abort_work to make progress and complete before the cancel.
Canceling first with the lock dropped restores that pre-v4 timing for
work that was queued before release. It does not claim to close the
re-queue race, which is a separate, older problem.

It is also worth noting that the suggested partial fixes do not fully
close the window either: gating smc_cdc_msg_validate() on
READ_ONCE(conn->freed) still leaves the small race between re-acquiring
lock_sock() and conn->freed being set at the top of smc_conn_free(),
during which a re-queued work can start and block on the lock. A
complete fix requires structural changes - unregistering the connection
from lgr->conns_all before canceling, and reworking the lookup lifetime
so that in-flight handlers cannot reference a connection that is being
torn down. That is precisely the direction of Mahanta Jambigi's
net-next series ("net/smc: fix clcsock lifetime vs asynchronous
paths"), and merging a partial version of it into this stable-targeted
fix would both expand the patch beyond the minimal stable scope and
collide with that work.

If there is interest, I am happy to follow up with a separate patch
for the re-queue/unregister ordering once the dust settles on the
net-next lifetime rework, since that is where the durable fix belongs.

Thanks,
Qican Ma
