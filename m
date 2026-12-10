Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888365;
	b=3mbCGvDSbsCBIIw/rOK9zybnjz3vYZdlkUMWkvLvTgdR8HrURBkxZJGjyusOvPVb8EYq
	 ubjDxBMG0jrJTKQxm2VB/kiPwTD+G64y4siu981Lm/0N3/1vvMA8zbQgEh/C3FZ2Uf1ax
	 VEQyzkYFhrXWBRT81ii5zrRe+Rhh8u6qEajP7Bd+Yw4fmsXgxq3ewfqRr//4Kdiid8Kgo
	 gMuQof7mb0yLGgmjDJR0Q5fHfXXvn1cfBBqCaDST41A3len8pzHqqRG5X1eu+FOCz619z
	 g8iSJG+SUn2hJ8BYr+IKHlPReSuDdIs/OEaJVT5pZu/H6B5Gex9/+SX/b6L4GDa7mvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 Message-ID:Date:Subject:From:To:Cc:Content-Type;
	bh=yQB09YYhLcd8gvbzCEvAoe13unH0fOYr1e6gLNsGYMg=;
	b=jps+NiHqWKDK/LnZ/R5px8V2SmJAfZF7fVOLlQCpo/71bPoueirX4xxq4VPLZy6/7A/E
	 X0W5RLZcaSVzvpnE4v3v5VRlH7ku81lUYfgdBiiau7p1ynb70i/IQxMg7gYu31g0H8LwG
	 JW3ZZx8prrjYgRg1OzMkyGhNqXRe0TRzCx+O1FmfONGpQm6ycXJMO3Fv5/nPnkk8CQulm
	 gHrxaGwGoYFXt47du1NfrGmN7+0B1tJZ7xx313To0+LYtAUHDxYb5s9qJgene67wce2qc
	 w4CfxFHoZk3SR/y2SVV7ZlGfCDlL9BXBLGD45Gd0DuFnHkBAd0DW49rRVl314dsOiZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGtd9gp9;
	arc=none smtp.remote-ip=209.85.128.200
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9DF606A687
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 07:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9DF606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGtd9gp9
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-869553205a7so24363957b3.1
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 23:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796888364; x=1797493164; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yQB09YYhLcd8gvbzCEvAoe13unH0fOYr1e6gLNsGYMg=;
        b=CGtd9gp9ljF7ZdRz8SL/taAra4oCFApkJMsjY3WXvf0uXUuuKrpCDcVEckl5+mk7Jd
         /V6nljyGXyMawlWp41NRZrVLL8SzZdnrjbiDxmWofjfG5yYwlotsk9OHc7Pqk+Yt7Yyy
         eft0Wd+n0daol87D5X8d8rPWWOrPKMTXSFz+ZtgGbO58ogpYFob9mqZC6eS5Of1ZQm0a
         xrsBJxP0tTnxk+MDajZylBxHxUgK0turlxTrULcdLdY6SmTg0CiYorNFbUHs1jAHSUs1
         Rhr71Bo8Toy1rr3q87Gtm6y/DjMRcq3U4h/cztBocti9D8QRpM9l+QT9WpU6WLB5UsHN
         C1GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888364; x=1797493164;
        h=content-type:cc:to:from:subject:date:message-id:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQB09YYhLcd8gvbzCEvAoe13unH0fOYr1e6gLNsGYMg=;
        b=G2l3yXODbFDZhhSzJKG73YFitgAo4CVeOG/6YCkX6U0tIkTUDZkNPyOadZYEnvoq6/
         RYmds/wYNB1t8l+T/qJgQLVuC3Eh+YQCq/fRuIebmKyaxbY00FtEcXhOiQjbTW4+FqEd
         vqaFh7Pc1q/+MGpOyYkN4FVIf21lakGWVIx4LLxVRBKGCOjdjJoxrCNGWIDt74Vhw4Pj
         b+NDQ2GOVwP+wQB+VZaUGf/iy4yHmZx+pHcqgJuNvlK94+qT5Su6k5kUm/HXP731v0g2
         IkUTUSZpnJekvzqPdDqoIIp3z2PdcUa/XYmAGuKLieYnw+0tZjz2AGLaqZEitsdr43IL
         6TMQ==
X-Forwarded-Encrypted: i=1; AL+hErGxCjyd7MJe7lpdoywjxx1bouZs9FZPZDJN3xVqLNPdRJJRaL20DagmBcaP1Jz9KuSvVEBFXLvfVPeL@vger.kernel.org
X-Gm-Message-State: APuU4Z/tfXZUAKGV+xh/HWaTCy5G2G00J5r31aHdnGj3fE7f/7wqUT11
	REmX5g/XqsU/N1nt1UTa2ktFiUruzs03uraopAI9anHzRwmFDtUb579s52c0YiAQyMRGON+FnbH
	m5gM=
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:690e:4386:b0:67f:f79a:18ea with SMTP id
 956f58d0204a3-6802dafa1fbmr1548597d50.23.1796888363596; Wed, 09 Dec 2026
 23:39:23 -0800 (PST)
Message-ID: <autogen-java-a0178cb8-759b-430e-98bd-40ed633132a2@google.com>
Date: Thu, 10 Dec 2026 07:39:23 +0000
Subject: Re: [PATCH net v5] net/smc: serialize clcsock release against CDC
 receive path
From: Qican Ma <goonsomeway@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com, 
	sidraya@linux.ibm.com, mjambigi@linux.ibm.com, tonylu@linux.alibaba.com, 
	guwen@linux.alibaba.com, willemb@google.com, linux-rdma@vger.kernel.org, 
	linux-s390@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Hi,

Both High findings are overtaken by events in v6, which is already on
the list:

1. cancel_work_sync() on a never-initialized abort_work: fixed in v6
    exactly along the lines suggested here. INIT_WORK() of abort_work
    moved from smc_conn_create() to smc_sk_init(), next to the other
    conn work items, so it is initialized for every socket regardless
    of whether a connection is ever created. This covers plain close(),
    listen sockets and the smc_close_non_accepted() path.

2. Re-queue of abort_work after the lock-dropped cancel: this is the
    same pre-existing deadlock pattern analyzed in detail in my reply
    on the v6 thread. In unpatched mainline every smc_conn_free() caller
    runs cancel_work_sync() under lock_sock() while the connection is
    still registered, so the re-queue window exists identically with or
    without this patch; the commit message explicitly scopes it out as
    deserving its own fix. The lock-dropped cancel here only restores
    the pre-v4 timing for work already queued before release.

    The disable_work_sync() idea is interesting and would indeed close
    the re-queue window for the __smc_release() path specifically, but
    it does nothing for the remaining smc_conn_free() callers, so it
    belongs with the structural follow-up (unregister ordering and
    lookup lifetime) rather than this minimal stable-targeted fix.
    That structural direction overlaps with Mahanta Jambigi's net-next
    series, and I would rather build on it once it lands.

The v6 thread has the full analysis; happy to continue there.

Thanks,
Qican Ma
