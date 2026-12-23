Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056099;
	b=TIVMdiupkvF15tZgfwkt8PXUK2yc/S7eyPL93y97HgR1CxQAAjusIAmFpPZV+zyU1UAv
	 byOYRSNVKhrsXP4AFr/ql3xUEhTpuTI3AGpU0CTKpdcY7kHZ2jJUGRz+yL7miyJIwUGRT
	 FPl9hQvmFzpkNLM9ycYDddPWyhzyiJlFiFrGZd/S9/6qw0dO2q3jyC3wgSxPuoEDgfWN5
	 avNQNudIM1aoNG2COXEPSNsT4r16ZZOHImc99ug8EfsvaTt/NcE19z+ZqX+e79zzimGf2
	 ZNI+tgyZIHcAwuqCHfJQlO0a52nVzn4yhDpRdz2QPasQQBj4N26BA6HsW8gs3QSC95A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=23JL9HRP4we1Tfw65ymSsodDEZjN4DgeCDeSw+MjieI=;
	b=W9PdWTtm5SgEV3QydbLEb1yMO+oGb3TYisUNR9aWVnF92Dnfb3O4m9pQCVqM+g5l9Dn3
	 GAaSU0NLjBPxCTs3nbNblT2/fNeVyn25UuBt7X0XE0A32aAvg9u7+0OwtoDTafNy26772
	 0aVp/k7ngMcD79fRWmzPdnyjlbTiCOaSYzzeHLQLeYjWJQiTUQP/uRAYGW1vciF2le212
	 Z0irJB8u60dqPa/sHkyS5/ZVyQlOk+GILCibJmAHMJ+GjKpttKbpOZLv4arSd7cOIQQZ+
	 cwSg6zgZO+yvQ5aO14XSL7VQtBN9D10vO1iKNOjg4iqukbtoErv+JhFb3BKZiOOhjcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=RYMWrBhE;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AA8606A31F
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 20:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20AA8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=RYMWrBhE
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c56b64846dbso414178166b.1
        for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 12:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798056096; x=1798660896; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=23JL9HRP4we1Tfw65ymSsodDEZjN4DgeCDeSw+MjieI=;
        b=RYMWrBhE+jyndQ87RvzR3dwT00PwUQmhl7nn1wPfkmzfvomZtWYcumpdwZmS8pIkZP
         IsgxOmm+xIwuNAhmTj/sdmgho9rmLbd44YWeF26TAa4JsMW/CrNIW9vLR69F/mM4PrRI
         Og40bpfyscArt5Z5//+g64oFYuGGQWPUoEfnw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056096; x=1798660896;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=23JL9HRP4we1Tfw65ymSsodDEZjN4DgeCDeSw+MjieI=;
        b=Qsgf5B03P0Wh0xA78ry7OvgJlQqf4uDw+j7k0msVagYlPxp6/ckNRT9Ea/hNL4db9x
         WatIXTFJoMgu20HCtAmjJVyYkY84aHV5c89Sv4zbN9TOWBr+p7ArngTO4tE5dGQ+Hnwy
         PUep3NJSuaHJkPyFvFxOD0uJl3OcGGTkRXlT96LTSOkekLllNjhzqCL4Agfp7sFNECj1
         POPD7T/X+bEVvO4+8p314ueI15sn8aGMKf0zZeTixSGW7na4yssIv9rR15XHtpMXW2tE
         IRBeje7Y20OjK29iw/+pNlJ/aVR+dy1qEhTB2xjWPNhAbd5ZnMJdHTp6FRSLGoH6WMD+
         F/Xg==
X-Forwarded-Encrypted: i=1; AL+hErGQqPOUik21KMvXSa924GRZa4Pwg4wP8UphTS2v2dwmHDuwaEwBVdSAgjZMj0oMtP6g2U7C+mdRmbF/@vger.kernel.org
X-Gm-Message-State: AB4q+uGYxLOQkpaWEzuwDMC5fiKQIUEG/+B/AV0Xh2/iRJqbO/BDpAO4
	H6IuEmomQvpZJxjH1EMhWHx6Z0lz/Z7aImeV8qzB7pSDo16gWUDu2lmjC1WY5OZsdlOTpPJxOUz
	2c7lLBh8=
X-Gm-Gg: AZFdTZfUcep1djQNfT5nJGKnqr2QPHXPZP1XBmSCL773NBDSz0F5OmWsgqMkt9+h2Cg
	W5deZBxQfQQlt1M811HV3oZPcXZhtxQEkaEXIQENoe9vBioZ9ZGLx/lQa174W0izRXaQJRTXOQa
	tTwMz+xqicqEpsBakgzyQmy6zthM2O7dK8HUXh7rJS+qvrhdBho3RbejIR89kijlYyEx8uTbukC
	4kt0pV9nJ1u369JqUzMySiZCSEMb9XrTnRJZc8WevPDxLYaDq/umtEWxJNxVq0rXKa+GDn2Tt5r
	bHvqm67JGV7prZGXqxqs+BbamotiTD0tnoPPuVASGNKK0pYa66Y/GGywZMnSSGCVxaNlOctj7Kw
	3C/dfXCYtmMYJWpobZ2xINjcZxfWt+dbezxxeVrggKlxd88PPZBVBN+qeOrbdgzHlcK7+jZ0ATC
	E1tO9BkauuDRdB5bIndss5RbGN5/WQKMS98pi8bXYGEdSmsE047qDOyn3PtQ3F8vDqPDTehYzu6
	WGZV64Jr3y9zdhCZ8vUCj7RXJCdM+2qXYNCJBlnXjDkbHSesWP2jt3ZvRtRC24Kg2i90lJpGjHl
	4SB01BgMZXNWaKvTRWAB9wEq19UOLGBMd0cavMWvLmEPbKn/ckfeRoCL0wJa3c38Fkbkm8Wi/Yn
	N76VbXUZCTOf/w+u/XuxFq/L8
X-Received: by 2002:a17:906:c142:b0:c52:6c3a:58f2 with SMTP id a640c23a62f3a-c59ea7be753mr504478366b.7.1798056096522;
        Wed, 23 Dec 2026 12:01:36 -0800 (PST)
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com. [209.85.218.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6327c2sm361512666b.53.2026.12.23.12.01.35
        for <linux-s390@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 12:01:36 -0800 (PST)
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c56bf0629c1so409627666b.1
        for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 12:01:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGPFOKxmnapDJ+vEa31GiG2PVmqWu9or9hfedTADd9kyRRudD4/hqbA8+FOuiNnH81r0Id1S+r4qa6E@vger.kernel.org
X-Received: by 2002:a17:907:3ea5:b0:c56:5a5f:fa38 with SMTP id
 a640c23a62f3a-c59ea80c655mr443571566b.14.1798056095385; Wed, 23 Dec 2026
 12:01:35 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218141801.3474219Ab5-agordeev@linux.ibm.com>
In-Reply-To: <20261218141801.3474219Ab5-agordeev@linux.ibm.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 12:01:18 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh=QN4HkOnOopnKZaBF0XzNfY2qopdqhmU7BUzhF+D=0g@mail.gmail.com>
X-Gm-Features: Aa3M54qLdmfv6Yyuvvr-JtUdjHo7yS-LBpSiLojow8ybEHG7eKypbtBsEQLdqsA
Message-ID: <CAHk-=wh=QN4HkOnOopnKZaBF0XzNfY2qopdqhmU7BUzhF+D=0g@mail.gmail.com>
Subject: Re: s390 updates for 7.5 merge window
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Alex Williamson <alex@shazbot.org>, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 06:18, Alexander Gordeev <agordeev@linux.ibm.com> wrote:
>
>   git://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git tags/s390-7.5-1

Hmm. I've merged this (commit 5d9563bc7752), but I'm not seeing any
pr-tracker-bot replies.

I don't see any on lore either, so it's not that I've lost any emails.

I think it's because the email is missing the "GIT PULL" tag. Was that
some intentional "I don't want the pr-tracker-bot noise" or what?

            Linus
