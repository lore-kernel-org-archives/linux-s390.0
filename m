Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796570256;
	b=hXWTUpFsXuT6qH2YM/QTd0Rn0G4s9X1yd+kufZuu8E2uv0KBEg7n1bYTMv2Dq/pku+je
	 TInBh3pVYDgVHWdzq62XEr4jioEZ10v+ZSAZfcCTD12xYAxx5it4LdYH9vnr4nEfFXF2Q
	 DOl0HAots6LD/Th2RyKal7Bugu+nCNMMAGy4+TMfQufVkdTAXoYzFNEVz4xixdrAWrucP
	 3u0md1hxDxvsMzvJqBggsJhacElUTxHS7c7Cpnnr+urRT916l63+7eby7YFb4grX7mc6R
	 Be5Oy2sorYk8vo0o+25t+H1180XAn3pQMxBMszvfcZ63sTKiXPvKajqQVopUIrdy7aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=w3HJ33G+FoWiHPoNE0ddp/dvFs0fFIL/GMhLi73medQ=;
	b=wwU38clXZPvN2DybKp0H7/c2lPjxjRTGD9rVhnnH9uP4Z5QQxvSLn2jG6tWBhcdHrotc
	 OD8p8l5UripCHG/AGxf+jAmI1PRTn11XjgXsKenUJdxdoUIKStLItiTYqg5cheHI0q5g1
	 775F0epAJt/cBz/C6CuIyy16tM8REX1xokO3zXrTDdH6JHLAnPhuAh5sfTs7stHVZYGTg
	 jDIRJD0XvFTiVP6wmHuLg0oQdiOmwKlc9hlJCUa2hRlD9UkgOU0iTeVPm5gc7Wfpfwhp9
	 2RYWuOFUE90yPyMnK71drFyELkLhi1tMw1i2/REJP8GOKUddGViUbCz5pK/mPi+nA2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7UhWq7l;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48943606A321
	for <linux-s390@vger.kernel.org>; Sun,  6 Dec 2026 15:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48943606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7UhWq7l
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1128091a91.0
        for <linux-s390@vger.kernel.org>; Sun, 06 Dec 2026 07:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796570256; x=1797175056; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w3HJ33G+FoWiHPoNE0ddp/dvFs0fFIL/GMhLi73medQ=;
        b=i7UhWq7luaeKAXVQt23rakqHhD44Wf5NgIU1DMaKANwu2aVhCByDeXXCijmQ2sO8Y5
         RWjW3wholuV8Hjh2sDvUzicK5pDCUTAtUSUDaY8nLUbGB/NUBSFxFBD0tv1k9Of+bOfo
         w4yW33vyvS1SHdxXeoavkLM4c45U/2OTK53NXVBjhozzoumFY7kyKPDY0ycrLfScDt1S
         9LgGe8a/S37tgIuswGPddolyjrB/H6+GKtX1vKxGTE4mkLvscHLbdXTlzy1q9a/9ScdV
         WJaI28S1J5hXBdruV6dNcrcsj0lQVJObMwVeS82pAJ3hAzUW4pLpyVyiDQIkIyTOqSJB
         SRxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796570256; x=1797175056;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w3HJ33G+FoWiHPoNE0ddp/dvFs0fFIL/GMhLi73medQ=;
        b=bxW07Bkz3edLWnt0zPk6Vm+YIiiMRnsfzZbgahA83Ad7SJhoxTKjMDm7m9/+GCtTSy
         3pv3qBEQgeERNCmRlFhHRP9Ry34qxSjsdKqJ3QSy5Z0Xv+HMI7awTiwgKm0rg/eKKGqF
         o5EKsVv2zrvleQl2Tg3BJALt1A312GDrLNQCaAOZ40UD6UUYtWtsDYlNAoDMJKpESsDd
         jUd4P9EuoSGBXaGxDkUeVRujQxpmRIVfIcuioRGk0IXd80aI/z7lrani726yCxCAX048
         lvoprZMFg0Es9kNEQpH8oPAdA7r5/Wo48NDBhAXoFo3eJS9vCTk1HxiKOP/T3BkNwMJV
         21Qg==
X-Forwarded-Encrypted: i=1; AL+hErG830Dvi3mkWF2zJslIQDbchqnMS+fL5fhDn3EhpPSkcTqxw0whPEK498+bjFIHprCc0WbpvgqDVeeO@vger.kernel.org
X-Gm-Message-State: AB4q+uEeadLRw1WnRqFHzxVQYKX88CQ0yplhu9jpRnRz+/N7olPLwZwS
	DEbk5HARA6lr6vYNU2NrHgTzhAb9/u5Rw6XpbTtTGB6TajLAqYjzYvRp
X-Gm-Gg: AZFdTZeu7xxBxWRAzGZkl61qyYoDHJ4RQrqN2+KpuACw0pSv70+N6af210CjDu5Civ6
	3wkNEYvG8K2jeWiJAvWfmKhlkwWsPnbpaxb20oBrS9StAJCFWNjEOb4yKWqLPzpYiykG5eZtnVB
	qE6Fwu7NCs1XWAO8rbo0K8TeZVabyCibojDf2KnvdQoNX5Y2vXb8KJnRZ1/defmNQyYFWbn7ySy
	aEUSxrUCNkAny0kOnTEEGNyXRnYFKM7vh79XSDYdo2rCmPQGuz7+fu+R6dyfu7lxFslJmL3lAkp
	2eMRJcXTwiLf0d3rwUi6Mf2IQP1bVdmEvXPgpYl12zOXf4PonRnDzTUPzI0h7VffYH+ppQ0FkAm
	xw/DhfUzKCH9li1JVsrJHB1HfMB60Vu6E6eXNR2TKG64JEs4PJ5H77veU0TdWFr0GVrn9xNsHAP
	MmiCpPcKpLjBQbkd5KN90vMOoYEjEkX4khVTRH9ZB10W6L5FgdEa8NDfDpAb0EY4TyqPZVOw8Wr
	Ma7u0BrLkaCnZTCrEgVOch9V//7/m86+z++ErRjJC5b2fBOBVJt1N5yvOIMk/yqM8IEv1j+yyFK
	Z2pNTFWFIgWKj897WQ==
X-Received: by 2002:a17:90b:3912:b0:3b0:a3eb:75a0 with SMTP id 98e67ed59e1d1-3b5e05d670amr7109011a91.23.1796570255623;
        Sun, 06 Dec 2026 07:17:35 -0800 (PST)
Received: from CanCanNeed-2.local ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm18248302a91.5.2026.12.06.07.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:17:34 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: mjambigi@linux.ibm.com
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v4] net/smc: serialize clcsock release against CDC
 receive path
Date: Sun, 06 Dec 2026 23:17:26 +0800
Message-ID: <179657024601.87770.10289400123103256144@gmail.com>
In-Reply-To: <16726245-1c75-4efa-b259-7d528ff58713@linux.ibm.com>
References: <179635082914.26472.6075133370101625319@gmail.com>
 <16726245-1c75-4efa-b259-7d528ff58713@linux.ibm.com>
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

Thanks - v5 is out.

You are right about the corking overclaim: smc_tx_should_cork() also
requires sndbuf_space, and the copy happens before the cork check, so
returning true there does not prevent RDMA writes. v5 rewords the
commit message to state plainly that the guard only avoids the clcsock
dereference on a dying connection; transmit activity remains governed
by the existing EPIPE and conn->killed checks. I kept the guard as
cheap defense-in-depth rather than adding an early error return, since
sashiko's review raised a fair question about whether the cork path is
even reachable in practice and I did not want to expand the behavioral
surface on that uncertainty. Happy to drop it or upgrade it to an early
check if you prefer either.

v5 also addresses a regression risk the sashiko review found in the
reorder itself: the cancel_work_sync(&conn->abort_work) inside
smc_conn_free() previously ran after the lock-drop window around the
clcsock release, which gave a lock-starved abort_work a chance to
finish first. With the reorder that escape is gone, so v5 cancels
abort_work with the lock dropped in __smc_release() before calling
smc_conn_free(), mirroring smc_close_cancel_work(), and compensates the
scheduler's sock_hold() when the work is dequeued before running (both
there and in smc_conn_free()'s own cancel path, which had the same
leak). The remaining callers share the pre-existing deadlock pattern
either way; I left a note in the commit message that it deserves its
own fix.

Thanks,
Qican Ma
