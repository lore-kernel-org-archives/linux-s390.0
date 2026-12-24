Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798135873;
	b=16J9OmB/BKvcodlOTOOUqByhZ1qATPh3YfbjgfR1p4kFrz/bM96rvpZbtVgFVRkSRBDq
	 GsG2B0a1suNnWml0ssSEICwxAaUKXO+p2OhZd85jXvulzEH2w3t0ZWCp6LSGsmEN4FkUG
	 IwrAAZqfCGDtQRKzyhxyt3lTzjP2Mn1e6D2PzE3ZfgDuX3/3ZhcISAFlBwEkvjUNMto1e
	 bAxE+Ul+RUedRNan28WMKIHb0d2E5d2cV6LJ8vIVNOqDv1QT+iB2kq1fs2zriecORGMjB
	 xNGExwz1646VJj1jDt4AMEjkc8kSKAary/0jmNNZomEim6wwRpsUpFej0B3dUo7MYVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
	b=RWFOxAWmhfbSlrHu3cq1B9QRvMiLpS9T2rckMZqHzUzvuio7hwGj1untLi5Oayg8AKhS
	 1yQ25W0SHNP9UNOwpxaChmBQB0WDEMSRSufFigWzjxlNZH7SVS45eDY5aZYAAgfIyXI0C
	 KwrbiNEb7Ilt6gKSPQCWo0ieLzbRdr26ZKNRTr0Bj6/mf+rWVqY0/YSqfiABjg4uv4/RW
	 ywmsD917c/q1+fO+YrHpl46oWRdsvn2SBZqEq6W4Bt7beHSgMrS3Oiwito3ZN0aQp7yGi
	 3lvsr8ebRyu0G7vBxt2M0EgBt//cD+Wx/q51EKRp5L/Jamvr6GU8CzDMSz+b5YW51MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL7nv848;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD748606A31A
	for <linux-s390@vger.kernel.org>; Thu, 24 Dec 2026 18:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD748606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL7nv848
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b7bf894fecso34941337b3.0
        for <linux-s390@vger.kernel.org>; Thu, 24 Dec 2026 10:11:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798135872; cv=none;
        d=google.com; s=arc-20260327;
        b=G9EfU265XEvGijukCli5wu0JGsJIQpEY/u/8l4BQlyuXddLlQrtmpNhMTtnRqSHlXo
         28q72CJoWigtRsH1ruYfutGPIt7Qs+wxGWPiENC2NLTEXLPdFpdupyn/jPELjMj8NPVg
         /LPhPXwWGL361TPwICk4Ifxkbgl6bRQ9bc2qt+JRvNCbOGsVX+TvxLKvrTbkU6KZ4Gmz
         RsYhHLQj9MFvyDdpFMaspbYc9VHRoJXXzdA3uUw+3MLzZPZen9TdVikafnOihQNk1VKH
         6zQ2jVkV50nz36XmAHReyvXh/px4BF/Qfj1EFTgnWqMGzrw0AxkkgA7FW1PsYTyXi86M
         E1bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
        fh=sq+P20pPar9H5BmxYoYWPRq1yjdhR+rels5K3KB+48E=;
        b=sbfb+EGDqG6NclobhWg5/jEPaJ24V1h5tG5NsiL/z2gPgny95eiacHFFnQCrbugHT+
         eEhFgY8cRR9yOePBaR1QhceMYA2wfUF/ilODfoLn9aCIoPSPV0f6oVMgHaJe0JHJlzZZ
         vsfna6pTGisssm4N7y4SDUr3zLOc4alGjvtbt1r4j/CFMmKPo9L8QN9Unltc2BKKCv/s
         yuXy0jiYDFwDs1qSgwUF5UfDL883LybvRGDg7wy2pTIOycqEVFd3a9ocy+86S1MDcAJr
         xe8WjvlBdBdLDnMKobJKn1asd0Ygp4YsZLLJVLsJsa9daXhnjsIPVgYq9t/K2Y7Csg1X
         pcoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798135872; x=1798740672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
        b=iL7nv848tueVXtia8tjMAJmSYGP4hgAN/HwTVUa95Q663L4Ber/ph6fecsneuxiM3Z
         OtXWEEUOMTFcOwMkpU7sN350in98CuQQb0nv66TgKbKfTTneTPac1bCIzIc1Tz5uIOAh
         m3Qys/vaBXBIc6UQUVbNBMStbQ0eV+FexANd2/bl6B/bjecin8nkH5gYLyPxvFtNe8bA
         rY4gosiqxXDaUIMqu/aYu2QzEAZuVYd6mkI3lrGIP1qK3AHZqHhWmJJ7DEk6gTpr3whK
         PQYwo2HYjL5grb/9zd71/qNRw7f9YvSl9vzGM+okuN+wOC+zhWNO9evzIFS1aTEWSohU
         nA8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798135872; x=1798740672;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
        b=of3Sg6Ow/wEasu6x2vyVaLl9igxr+fXCaUfGAqxf2HENQsFkSDmCws1hdYxjISg54M
         C5/QkqziLhO2qa8GeqezPx7Fo6ejG9gKMJEQBEEb+t+12b6TgKh4tW6MvYFXu5fr35Un
         KsQa/bVCOQrhLsFcol/tSndF08TdJNjg2xRUnA6Xna950SlJZNPlQSdKE3l8HNHdvXdk
         cwYiNTAtb4h+VhEnS4Wpj4gbILpR1LvdKPwOOSEN4C58ThFLCO6Ms/cZOGHon8qIO3l5
         xPBZmFPDsHJTVRrE8Uvm/skkeVmGX625bYNSAvvFDxQkcesHJqHs3CbqgHG4v1GCLFX7
         Ap3A==
X-Forwarded-Encrypted: i=1; AL+hErGMYgENnSx+F5OLoRyOZc//eOSUY9rtys0k//OYMUEAlQSazOe+b2AA5vJnDETs+F/lf2dTM80tqrW8@vger.kernel.org
X-Gm-Message-State: AB4q+uHJHYMtt+zeM4GESbdk6bPUUTesSke7ZQrwtNL+/gZOsmeIaE6F
	3jHjMfeZiSsj7WKmDTxdwzLXbWRT+j+GzxZDNB3p9GI+LBy0Tvmkt/2ymmS699D04EyWloulH59
	eM5vvEfRXOFXMPC0x1NVYqJ3oZ5WYO9g=
X-Gm-Gg: AZFdTZfEE4OKw5wuHBiA5atMF4OWl8aPfPmfNeELi3K0xTce5FVX0lEz4/056sAc9Ac
	GA4TT+2bxnHDExbXhhO9nln4EYfrB60GoqtHofUotzg7ZCu6KjhyVkzNR3UEfAEk6GFIcsF/l+9
	5SfFM2zJ9THyNBrkCPpBtQcAA//tNYFzSw6AweHU4N633gCrpoffQFxwgpUCKByYPQQFC4ObgZ+
	5AxHrs3ce0uCViqsQ+Dz2ueGlluY3oGSU70vipp3G7+1GN8dV6JRW9twi8OOaqcNEZLtianfJuw
	H8w2JQ+5u9rRN6ylND85Il2Z8gp5K4NvoIll9bdzxaJ5aFsFyOgyGVtN2mXXtKBLpwpkfQXSBvh
	riW1zO1iynBzUCiM3HCU/56vI9rR9QMV129hwfUpXhzkuABLpk6y0eoT7TMR1gMk5nrC2UP6Mwf
	N9krqePq2LAI9I4Kw=
X-Received: by 2002:a05:690c:3349:b0:8b9:cc9:eb1f with SMTP id
 00721157ae682-8b911a7829dmr37110537b3.28.1798135871788; Thu, 24 Dec 2026
 10:11:11 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223190050.2063989-2-bestswngs@gmail.com> <20261224053439.95347-1-mjambigi@linux.ibm.com>
In-Reply-To: <20261224053439.95347-1-mjambigi@linux.ibm.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 24 Dec 2026 10:10:35 -0800
X-Gm-Features: Aa3M54p22imoVNrOfbQUwTkMzv2Zev3m3ym1PmusVRAE_-onK00YXBYJ2lbnR9w
Message-ID: <CANgPUi3y2Y2wGyhdNnYu0rSTF7z1KL6t3T-jvLmgeVBotgV0YQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net/smc: reject CDC messages after connection teardown
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>, 
	Sidraya Jayagond <sidraya@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>, 
	Wen Gu <guwen@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-s390@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 9:34=E2=80=AFPM Mahanta Jambigi <mjambigi@linux.ibm=
.com> wrote:
>
> On Wed, Dec 23, 2026 at 11:00:51 -0800, Weiming Shi wrote:
> > diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> > index 32d6d03df321..499a2473b79b 100644
> > --- a/net/smc/smc_cdc.c
> > +++ b/net/smc/smc_cdc.c
> > @@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, =
struct smc_cdc_msg *cdc)
> >       sock_hold(&smc->sk);
> >       bh_lock_sock(&smc->sk);
> > -     smc_cdc_msg_recv_action(smc, cdc);
> > +     if (!smc->conn.freed)
> > +             smc_cdc_msg_recv_action(smc, cdc);
> >       bh_unlock_sock(&smc->sk);
> >       sock_put(&smc->sk); /* no free sk in softirq-context */
> >  }
>
> This closes the reported rmb_desc UAF, but the failover_validation path
> still bypasses the new guard. smc_cdc_rx_handler() calls
> smc_cdc_msg_validate() directly for those messages, and that function can
> queue abort_work without checking conn->freed.
>
> In the close path, smc_conn_free() holds lock_sock() and calls
> cancel_work_sync(&conn->abort_work). If smc_cdc_msg_validate() queues the
> work before the cancel, the work can be cancelled without running, leakin=
g
> the sock_hold() taken in smc_cdc_msg_validate(). If it is already running=
,
> smc_conn_abort_work() blocks on lock_sock() and cancel_work_sync() waits
> for it, which deadlocks.
>
> Can you cover this path too, or clarify that it is out of scope?

It's out of scope here, since checking conn->freed there still wouldn't
avoid the abort_work deadlock. I'll clarify the scope in v3.

>
> > Reported-by: Xiang Mei <xmei5@asu.edu>
>
> Please add a Closes: or Link: tag with the report URL here.

Sorry, there is no public URL.

Thanks,
Weiming Shi
