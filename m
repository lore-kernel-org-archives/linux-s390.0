Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473779;
	b=BJGoxoiuXxzG1su44Ls6uWpki9zV9cSExJ1YIs0Frsv7TLorUCD81PYQL3SNI8jmc6+Y
	 QWGCUJVoL7EAALeaBVzaYGvZj+q5J1jBrHldNMc+3yMq2nb66UgfxR8evycVSJciWgjKb
	 DAQ/gIARR9U3LmeO7cq6mWi7rgfCmTA9/HwBNC6fjXHx3oefMpsT7cG3OW/G5P0QXlBbS
	 pA9CBegbHlmeeZbL1NVRRSOBE5sMydKjMd+lMdFPnL5q78NsXEyvKWx4UwTLPv9YA4Rwu
	 2kLmeJHOF854JKqdFHMgrTK8W/kYY951wJpjkxyZUAO+z+ECfoRasFVFanxh1EsDwHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=o3HygVthy0GnDkIrFfrxed7wblWG2os9oPwILpZZCQ0=;
	b=XFzm+xZptffXx9sVHk69NRBEOBwKByPJF/Zuxtvev2HxO3J0DD/6lmSHGV3excLS26G7
	 mK09VlHodC2BjHRjA9UrTfWYJAfFPeXvon55en9QjrlN12uNk/4Nvk3sk/MpnJtGv8pnb
	 OwoKaW1c00RoC8t9V2nVN0KsnsUjlOL6ww8eFvKbxD2IcInWG69yNwNvSsaL6akw3ZdXk
	 YnRZIjOmSuQo+VtF8GR3typKbh6dqy5jnDE/qWKPxaUdHNBN8SwFThh9z45FpytDQbV19
	 6fnlbzYiXxfCXWi5EkkMA3rqTXMMZQ5k952ESXMAPsT76C0nFfDlLpATOwLxTcmHsIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FLkYShGe;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3C0606A31D
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 02:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF3C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FLkYShGe
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602c9d9e1aso4618351cf.2
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 18:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797473778; x=1798078578; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o3HygVthy0GnDkIrFfrxed7wblWG2os9oPwILpZZCQ0=;
        b=FLkYShGeA6Fi/4kYeoiEU5AxblnQcYlzNI45BwaYXnZGJ5/WCpkVSqqK0w2ddKQxST
         VS1hn9m16RWsj0x3cPsfFrTY3b22MMPUYwKQDCXSYbq9LhOqzst9JZnVavIfcpctM0U0
         P3aDAEBS7Kle09UikKJU0ZFtF1UUmn8xmaUgBh9Hq+M4TF3wRghCB2ykQA1otx7VmEAJ
         k74CImQ5lyfBcrgma++vhfk74x01Xo0HlwAqjKLpO0D8n93VUBqdaSJQg21yi7dmq5cJ
         /1v0E0xN1JN/mn9RtZbuYBFZnYWvpoER0WHFK51VVBDeg2MUSQbHhxsuc2XOaRNKdHuz
         xqVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473778; x=1798078578;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o3HygVthy0GnDkIrFfrxed7wblWG2os9oPwILpZZCQ0=;
        b=PFT+lbVLpNJ/PVq+t2lwenAqrw7uFarTrwYLuBDhZ06C7eV4NbqvsOFtNBfZgaAIGP
         9JApkqCd7gR/IGE5EXfARHumJ+ohiimMzzSVdu2T+4yvuSZluriwOSETnEcJR6kRleuE
         gTZhXyjKhDWA4tGBCxAPK0bvnMzOtTcDC0kysZjEDbajQpbU6IGYBPe52FDY60uOYRHc
         MR0yVRCUvaHKje2NGKk17z1gwM/Z1d9pE1AHveEiAVeiph46sktxOWyXeu3JUuQC5Yj9
         N9fhoRaIOimIHhstT9dv225w22byF9+6ppinf3BiE0bNiV2TrcXH2SK0e1ph3M0kqxyB
         2Smg==
X-Forwarded-Encrypted: i=1; AL+hErH+lZXLGlyiAtLZsyxpD47patqQVJnd6fWLZVrhgcIGRlOBWtSNGZcwfifMghqFW/bYgXj2Y6jnzHIX@vger.kernel.org
X-Gm-Message-State: AB4q+uEaUxc30hgC2jix9k/OpkSZ9ZrYcBnUaBWT8kVWXXpsjfq/ee0S
	pTmZS34XDmV9KW1w04HE31GrIWOyqXP1HdF3dzdOqGWuDHAjvnBMwWPiM3eaUl+x9IP8qmyupX6
	GDwOQ6V2cyw==
X-Received: from qtqt2.prod.google.com ([2002:ac8:7602:0:b0:54e:b49:7e28])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5d0a:0:b0:536:35e1:b5
 with SMTP id d75a77b69052e-560508ed562mr3373511cf.1.1797473777555; Wed, 16
 Dec 2026 18:16:17 -0800 (PST)
Date: Wed, 16 Dec 2026 21:16:16 -0500
In-Reply-To: <autogen-java-8fd83f72-7f69-4fc7-939c-834f4481f127@google.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <autogen-java-8fd83f72-7f69-4fc7-939c-834f4481f127@google.com>
Message-ID: <willemb.2521fe1592ab1@google.com>
Subject: Re: [PATCH net v6] net/smc: serialize clcsock release against CDC
 receive path
From: Willem de Bruijn <willemb@google.com>
To: Qican Ma <goonsomeway@gmail.com>, sashiko-bot@kernel.org
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com, 
	sidraya@linux.ibm.com, mjambigi@linux.ibm.com, tonylu@linux.alibaba.com, 
	guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com, 
	linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Qican Ma wrote:
> Hi,
> 
> Thank you for the careful review. The re-queue window you describe is
> real, and the code facts are accurate: smc_cdc_msg_validate() neither
> checks conn->freed nor holds bh_lock_sock(&smc->sk), and
> smc_lgr_unregister_conn() runs after the cancel_work_sync() inside
> smc_conn_free(), so the connection remains discoverable throughout the
> cancel.
> 
> I would argue, however, that this is exactly the pre-existing deadlock
> pattern the commit message already disclaims, rather than a regression
> introduced by this patch:
> 
> " The pre-existing deadlock pattern in the remaining smc_conn_free()
>    callers is unchanged by this patch and deserves its own fix."
> 
> In unpatched mainline, every smc_conn_free() caller (smc_close.c:159,
> smc_close.c:171, smc_close.c:454, af_smc.c:1020) runs cancel_work_sync(
> while holding lock_sock(), and a peer can re-queue abort_work through
> the failover validation path at any time while the connection is still
> registered. The resulting lock_sock()-vs-cancel_work_sync() deadlock
> exists identically with or without this patch; nothing in v5/v6 widens
> that window.
> 
> The scope of the cancel added in __smc_release() is narrower and
> specific: v4 moved smc_conn_free() ahead of the clcsock release, which
> removed the lock-drop window that previously allowed an *already
> queued* abort_work to make progress and complete before the cancel.
> Canceling first with the lock dropped restores that pre-v4 timing for
> work that was queued before release. It does not claim to close the
> re-queue race, which is a separate, older problem.
> 
> It is also worth noting that the suggested partial fixes do not fully
> close the window either: gating smc_cdc_msg_validate() on
> READ_ONCE(conn->freed) still leaves the small race between re-acquiring
> lock_sock() and conn->freed being set at the top of smc_conn_free(),
> during which a re-queued work can start and block on the lock. A
> complete fix requires structural changes - unregistering the connection
> from lgr->conns_all before canceling, and reworking the lookup lifetime
> so that in-flight handlers cannot reference a connection that is being
> torn down. That is precisely the direction of Mahanta Jambigi's
> net-next series ("net/smc: fix clcsock lifetime vs asynchronous
> paths"), and merging a partial version of it into this stable-targeted
> fix would both expand the patch beyond the minimal stable scope and
> collide with that work.
> 
> If there is interest, I am happy to follow up with a separate patch
> for the re-queue/unregister ordering once the dust settles on the
> net-next lifetime rework, since that is where the durable fix belongs.
> 
> Thanks,
> Qican Ma

This response predates the clashiko thread, which has a few unanswered
findings.

https://lore.kernel.org/all/sashiko-outbox-257817@kernel.org/

Also, minor point, but as you can see there the response is not to the
actual review email.

