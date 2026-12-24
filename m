Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093977;
	b=xAKKUNO+jkQHE12fg95AiGrfYJg+s/Pe8nHdjjYU7Y1/rDk7qtLnane8EuaIzCGqQCaF
	 p/o3PsLDnafV5IFIF/LRlHn3RRZ8InOVeA7SodUslU+NWg7uSgCW43PKvUyne/GRYziR/
	 VC2ZvsLm34PsTT4TcxIjv3zweNYNDP/iJpm53Xx9KuJDd5Eqhj+7s4ntqDa2Bn1Is4qIH
	 Crh9nX79qb84OSi/lFKWEdKc0PgLRJhfE9jHdcTXj/yhHEpgdqDZuB3n8u9LiGAg9oF5t
	 cuvgW5D3iZpOeJKFCvGoc+LRDQN4WpdaixiLrh1cNJwhNLDkst7KSscFuxjdSQ7A4cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ajhSdbTWrN+t3fRP14ok6Ayyw/OZLfG4787PWnXvly4=;
	b=h7dk4B5F/4uzBo4Kk+e9mBdauSYtrzsMRFPgr8xSfKykAzdP0d66VrTtDuoQBGO3IWut
	 m2m5klm48KzFPN+tSOXYu4AlHI6etzkhr5wxEezTK6szFfztKv5h7UORCy9J90aW+lRZP
	 gC/nqpZcnNTyVEZjAuSXfhbQ/iu+G+KQPn/GTEOFesGy0hCnfhvItGgJDt3Q3Y6FmMos9
	 3/HKuDoEtNmkKBjTgTG627UzWjhyT4jZ1EtvG9+n3tRTwCCJKnO7qLSU+xjXm3yHMFdNM
	 8EyDKHJwwG0Ju45TOSehfleAlksERZxV8l9vYPuZDvNwNi3hDb5KxUgKll2b0y2i8mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDCAXYBq;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CB4606A334
	for <linux-s390@vger.kernel.org>; Thu, 24 Dec 2026 06:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95CB4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDCAXYBq
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-15ea896ddc8so3144946c88.0
        for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 22:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798093977; x=1798698777; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ajhSdbTWrN+t3fRP14ok6Ayyw/OZLfG4787PWnXvly4=;
        b=iDCAXYBqdl67diCfMMpkHOHuHyaZnBZGU3R8Z82RGugQqgmkSy2KOOCNQ12YH+js2H
         n1j2xwGylku3yu93Y/NkmI/Fr3JxQWBfOBEDnPp4cOBmMuIQ77dF6MUYwGlkEj5fWRRU
         VPfcOBBG5v4dtWkq1j8Vw/Oir0kj+FFe1F7FQj9dyIjIX5M77+fi0zdzSdLtn70f2eEe
         3DyMre12G1afew+tTWNDA3HfhB8tcqAV8ttjRvJzl5m3/EOUdPfYKVNdIJhiwSvbooxb
         6m/ULy6DA8YcbB/rRi16J3KuDP3yoCLMYhwHFR7XBDeJD+lNZCDFlIT5a/eRmI4Obgif
         2HvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798093977; x=1798698777;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ajhSdbTWrN+t3fRP14ok6Ayyw/OZLfG4787PWnXvly4=;
        b=gnB1GSKNAcDlZM/QK4Ikb/fC0wSkgAAslLy45vHiP2fjbmPwoERv1ipOD1wszGd4aV
         IpNP0L3aH/+2wy3WCGtWfOQDQJVFqyZwjR+B+8jYagvRq5o83CHSKzW4gBh8bFWLVzQ3
         naDDBXAsiA2DGvBKsj9ixzBQ4+3+GaIh7Seu9ElXdqiYLKJxfmzOWzGbnVm0D8xkkv94
         omd9lFd5tBS8iLiyrTi9UAH3EPmeG+/bV7a5SPflxriQKiLuUB3lEXA6BlF7fX9IQmfo
         aGMAkw8clUQJEXb4opanfsmP3jggKNG8Fg8ffDktDEFbK+Lb1TK+MhDEA24grioV4TXs
         PJoA==
X-Forwarded-Encrypted: i=1; AL+hErFO4VT3p8ap33vGqfO0aAFyhcmxsDLy1gyC+XFU2Xk1rEYdmQMcKHDq4clQCULIlEkhRzNw4+AX63/f@vger.kernel.org
X-Gm-Message-State: AB4q+uE67VPwPtUg0FLyBtt+Gx0eO7X9LrLuLipVmW1unYnKwOp41BHG
	Ut/qUlFjNEVNa/cXcRpFw0a8idFI+ewY8h6nSSBlzHL/pLBJxr70X/sl
X-Gm-Gg: AZFdTZdJnDXe7EAtnA2zhe6tZvEDZt5OTF2/WQ2tsX6SopbLrwRbIo5Mu9Bajguu/eS
	BJ2gPVmRTxvR/ALe264e9NCDHZ5/onftCzhMW+hRjGOFfqde6LO47OyhsxDiaaqtPJunpiPYwjQ
	oxNqsSJ2SiREIOfXWmSLLb9CusRXKQBOE5fC10K/yqHjDoGN1MIQFjVF91wvzxJNEHFjVOdGOzE
	3nnGBI8HVkbynyJl4/hpY/9mdTT0fy77u0s/md+hFRikuhum7UvrqGacLP+vzak1G+l7ays8EEU
	Eb7iZmGof3wSh9Eh617VPEvlx1QWQaQ99gUq2TW7a3TvUUIsQy/HAIhaGeizpdyAjh8mgzdU/Ht
	wh6jhT4F/7H0edj32udfVul/NRDlLuQLAymtXunr/iHclhVY1zaIMUQSIpmtsjofffsluYXRZSz
	67z2L+I2rvTshbIG7f2mPVfHH5p8F9wif2GXydCwwB6vvsKQKG8+CuJ+Jlb2d5nSB0jj77vc9eq
	fRp3FTbgV7GbgHXJquXsx9ksdenW7s9ionkESVvrPlEOHK6ZO+8Jpw8aw3E4KHJPx3LsgjshBp9
	jmA88Apt5NYdGvEtLbvV0lRePC2AY216rJ+iDTTXVLkzNPUNaLiRoOGoZDpKoXd0iaKkBMKnKpN
	t0j8vQ1Hz/sZlRMzdTT/+8m1vQSKAkr73MSRizoanM0ZHk7cj+CU3ax3YkgzfhD2MRMrnpcaqNr
	Uym009t/g=
X-Received: by 2002:a05:7023:c9e2:20b0:1a7:7160:ffc8 with SMTP id a92af1059eb24-1c9b6883eedmr7124144c88.10.1798093976706;
        Wed, 23 Dec 2026 22:32:56 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm37302386c88.2.2026.12.23.22.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:32:56 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: D. Wythe <alibuda@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 Sidraya Jayagond <sidraya@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>,
 Wen Gu <guwen@linux.alibaba.com>, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net/smc: update link references in smc_cdc_msg_validate()
In-Reply-To: <20261224055825.5963-2-mjambigi@linux.ibm.com>
References: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
 <20261224055825.5963-2-mjambigi@linux.ibm.com>
Date: Thu, 24 Dec 2026 14:32:53 +0800
Message-ID: <179809397342.21664.6694236168616383509@alibaba-inc.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Mahanta,

Thanks for the detailed review and for catching both concurrency issues.

On Thu, Dec 24, 2026 at 11:28:26AM +0530, Mahanta Jambigi wrote:
> Nit: the received sequence number is not stale. diff < 0 means the
> peer's seqno is ahead of ours, i.e. we missed CDC messages.

Agreed, fixed the commit description in v2.

> Please add a Fixes tag. The ref imbalance comes from 20c9398d3309
> ("net/smc: Resolve the race between SMC-R link access and clear"),
> which added the per-connection link ref/put, not from b286a0651e44.
> And since this is a fix, please target net.

Added Fixes: 20c9398d3309 ("net/smc: Resolve the race between SMC-R link
access and clear") and targeted [PATCH net v2].

> smc_lgr_register_conn() publishes the alert token before
> smc_conn_create() takes the link reference. A failover-validation CDC
> arriving in that window reaches this path with the socket still in
> SMC_INIT, and the smcr_link_put() drops a reference the connection does
> not own. smc_switch_conns() skips SMC_INIT connections for the same
> reason. Please guard this path too, or take the link reference before
> the token becomes visible.

Good catch. In v2, smc_cdc_msg_validate() checks the socket state with
smp_load_acquire(&smc->sk.sk_state) and skips SMC_INIT (and SMC_CLOSED),
pairing with smp_store_release(&sk->sk_state, SMC_ACTIVE) at the end of
handshake in smc_connect_rdma() and smc_listen_out_connected(). Guarding
SMC_INIT directly also avoids racing with smc_conn_create() before
abort_work is initialized and with smc_connect_rdma()'s unlocked
smc_switch_link_and_count() during client handshake.

> Also, the RX handler only holds a socket reference after the lookup. A
> concurrent smc_conn_free() can drop the connection's link reference
> between the lookup and smc_cdc_msg_validate(), making this a double
> put. What serializes these?

Nothing serialized them in v1 -- that was a real race with both
smc_conn_free() and an earlier smc_conn_kill() unregistering the
connection and decrementing conn_cnt.

In v2, smc_cdc_rx_handler() keeps read_lock_bh(&lgr->conns_lock) held
across smc_cdc_msg_validate(), and queues conn->abort_work only after
dropping conns_lock (taking sock_hold() before unlock when aborting).
Because smc_conn_free() cannot reach smcr_link_put(conn->lnk) until
smc_lgr_unregister_conn() has acquired write_lock_bh(&lgr->conns_lock),
erased conn from lgr->conns_all, and decremented conn->lnk->conn_cnt:
- if the RX handler wins conns_lock, unregister blocks until
  smc_cdc_msg_validate() finishes switching conn->lnk, and then
  unregister/free drop conn_cnt and the link reference on the new link;
- if unregister wins conns_lock, smc_lgr_find_conn() returns NULL and
  smc_cdc_msg_validate() is not called.

Inside smc_cdc_msg_validate(), conn->send_lock nests under
lgr->conns_lock (the same lock order already used by smc_switch_conns()),
serializing conn->lnk and conn->out_of_sync updates against
smc_switch_conns(), TX paths, and concurrent RX tasklets on other links,
and smc_link_usable(link) prevents switching onto a link that has already
become inactive.

I have just posted [PATCH net v2] with these fixes.

Best regards,
Ruofan
