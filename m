Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798787865;
	b=c9RlPsx4q/ZRQUaNADF6m3Ls9eluJML6tr3cbVWeSKP3r6nc+C/tVYR26tOcL/aKzHPX
	 jvO4qyLvl9T6jOoBgEYJTUrjzd/fbjNANknTL9vgHlHwdP0LkHH+SOMaV9S22fLBSwUW2
	 2SHu1y0Ix8mp4KL48BNqNBahpBXF186P7cYEYqPfOTJZHtswsyA5ff5QuDn+9Hhx7frFz
	 MPNAUzmQg3GW5DTQE81jeJ2Jgn3t3wurbdd1gkkKS7CC2Qn1YJVsTflxVs+bqQloxmouM
	 RthUlAX9p2uw8j8C01LPm8uDfhGzr1m/hcT05JqT6Z9UraaP7mj4dLv/pdNUXJhRuxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o0HryLaryRRzKhyta5jqzBFiimMn7uogU2XouOWr1lc=;
	b=gdlzxJTnSUnVYvP/GDH75h9OV7kXrmN3YwX1qMqk/N0pwarkFg1RzL/B+8hb0W3X2U+6
	 F8tHSAzLbbOBnkGLhh+Jfwsf+RsWePqo8B56q69F16o2WqZeOLvYGM1tyyzP7qu6cyr3L
	 t5UUrEdvt7b0fu96g9yqfm4N+G1dV1ihOkVKy7zTyb+INWGtm3m9WmPWsL+U92jJ0ApkF
	 OzhEwvD7lT55BmZyTbeUtasUxsNB6IKKgcTVPyiSp7wR7soMzyzR46/BtBgyMbW+8gsfW
	 5R7xpoM+TVDDCe1oOxC1XS+JA+wpdG611aaQZMI84oFFW5a2T7AZk37WU/5jSnYKptg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHuaTnh6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB08606A31F
	for <linux-s390@vger.kernel.org>; Fri,  1 Jan 2027 07:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHuaTnh6
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso7679439a12.3
        for <linux-s390@vger.kernel.org>; Thu, 31 Dec 2026 23:17:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798787863; cv=none;
        d=google.com; s=arc-20260327;
        b=ONMHyLeho2mVViXq/ZjGUWBsVgi4vZHCMDZNdua8NH7AV4ClOSf1+DknLNiAuZjHre
         UfLr9xXVOCWEqcW/jYfJLwbeXh9Ve4sygN3sItUA4ybIKxkeFbma1Mok+B/nE5NxKS+A
         fBHcTQk0jOHIyduugJwv6VfDybRn9WMqzhOVoSMvhRI3vlG4zYENDolCVaBklAIKv5AZ
         noXpjucVgzveywTPFUwEbYVR3bQpis1rCL4yqWgZ8qgl/irM5viTv1TOLA+4oX6XJwGH
         N7O9XC/wZHxT1s6oNaZejLBmCrr/1lyR0XXfnnCTu1hqY7sPcGuUMWyMPwMUxzGYG4fT
         2nkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o0HryLaryRRzKhyta5jqzBFiimMn7uogU2XouOWr1lc=;
        fh=vrFXAVQQYCGcb3yRk3nOePD7ypRJuNnnudQuKikZ0to=;
        b=OoG49rcbyj8KSEGbVufkf6WmT+2p/eY0QdN5FdRBOwcAc2aGITtwTgS4a2HgHSyAbq
         P0BUuCkuD5SDUWjKSz7KYSwDeIET/2yF3h8BEO076c5PkmzucYoY0+AW+4OVWz0QQanQ
         c83T96tSXIFX+uDPtGgJHPL6ajptrUK7+NSh9v36AdDe/KnT0ODTubD8EZDQz0s45PKM
         BpxXZH+ItcKyM7oLswioHkZ4lAHfKqwHYmWrVvwtqItGkB7qqcVa6tEsX7L2Oe7eA1s8
         kGRHCcTmov4J5nk3QR6GbFj9kumhjvM0A+A8SHVRlwFpZtRwjAY99d8hsOO8NsJz0u15
         5eGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798787863; x=1799392663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o0HryLaryRRzKhyta5jqzBFiimMn7uogU2XouOWr1lc=;
        b=ZHuaTnh63Dtp8v2+N/zKAhYCsW0FtRl39lqpp0n/PrXM59EULk0OvljRIu3OYY52+y
         LpuLTfa3I6kFiIJ7P0SF3362+lFKCEASDOEKoKUFIlog3OuZHA5+db/bTFSQ9OKEX2NL
         vHLg1e4RQfnPCWvXpp3dNkeFiGuslnOqOmV4PJoJvwZRCv0+oNIsq4eEUpZRHg4D8bgJ
         QPhi9kIGSXsyK1x++7W6F65iJyJEsBP+if6ZoF9WQAOxoqpjbh1DqCymWNFgeEwNNPBe
         ih1q2zPNz99STFQ81AOnjDu31Ufe3/egzatFx5mizbzaSdaznrZJe0hM1rK1ieFjjMWm
         ph5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798787863; x=1799392663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o0HryLaryRRzKhyta5jqzBFiimMn7uogU2XouOWr1lc=;
        b=LkjG3jCEB1Rhfxf7d+Z89pL/UMCMW9OjWPjqhWUQmFEk1v6wyR01V0QN2F5ZQQWgVd
         CHbcacrWXj/ggWr1kdXCGiytr5dkVQjIpe8/DUQpE49VvEs36JddP8e5JlXcyXOOmlwQ
         7JSA1hDdAE79iXW0+JTsrxjqOvWqdpLNvK+FVewyJoXyNN8jAd0/CVVia8fYD5GmwvRv
         TKOADQUR174n7spIgyfseKUWnBoZqATBL6GMBOZO7Bk27uGpXVOr3tahw2qL+nCEqOkU
         pvNek/CevewOIO+Mg7aDGmU0Ro1DMLc3Psj179WF3IRALc7WLXtsuHxqKKGHUO7NXYCq
         El9g==
X-Forwarded-Encrypted: i=1; AL+hErF1NShFLi+uxkkWv5c0ko5zbV1k5zjMtkogmt0kIOVYtYRo3gU+K9UhiIk12YSjqMH3KTekVNSaPehv@vger.kernel.org
X-Gm-Message-State: AB4q+uE+IV+gr9fBaWzgIE50qiCzvI5J7iXkD2ac0NRFxqFaMXCl2SDG
	jn8ePigN0p06Q/EejhACbc4A7GzFmYyyDEsJCCyicJDa5ojm1QPcMHucVA0DUkLJbxvKOfCTBhN
	Ra01deuNDcGKWJm+XXy1ncg+eulP8nqI=
X-Gm-Gg: AZFdTZcylmARBDV9vgVudiYUuHMkVIuOSD5DjkyaC1RPg9b6Nr07KVUPgLH0i93BCUb
	NTTmksQCJXDY5v0kuqQTl3GkDM5vQ/I9ZiSSY6cRwY06KggJ1K3ORC6giyBb6B+NGFKs4egsiHY
	0Irxy8V5bgnqjpsaLLfx4BjVo9aDTxZrBn9wZvtMfLVQuxMKOdTl0+u7uISXXs82AP6DimScEWU
	GNbYKzKYF0QqRCf6gP5UwpwBE4ZOdgB3IxZwKX51/yOShISrXsE1W6teEuGWH+oXtl0U31DcKpq
	kYdWSCIocF9DMTgRV6Sk9LS2LCh5hlSo9YE3s3A9PrrRpgZevk5EeysJpZEJ1KBKHodMOo70ZF6
	3ZKt9SqbPEYRCQ9sZadMBjRGTJWOqs8qaW6MM/ulA5VFkCT4X2VsS4myqtg==
X-Received: by 2002:a05:6402:5c9:b0:6e4:3e6f:c211 with SMTP id
 4fb4d7f45d1cf-6e43e6fc3ecmr283405a12.40.1798787863289; Thu, 31 Dec 2026
 23:17:43 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101065211.22132-1-zayy4699@gmail.com> <179878653793.3287.685754091335599944@kernel.org>
 <CAJYdxaprVgQPZ06WNRSk9wyZOM_jjF2qJrex8xSvwe7enWa9ww@mail.gmail.com>
In-Reply-To: <CAJYdxaprVgQPZ06WNRSk9wyZOM_jjF2qJrex8xSvwe7enWa9ww@mail.gmail.com>
From: zay yar <zayy4699@gmail.com>
Date: Fri, 1 Jan 2027 13:47:31 +0630
X-Gm-Features: Aa3M54qFwYbIPLljjMup9FReJ15s10yFukzH5dMcpXYWtOzV4ZFGHCmwLLFJ_xk
Message-ID: <CAJYdxapABGNLniyRmiVCPFeq53WHp2njnH8FdLtLssODF-g2qw@mail.gmail.com>
Subject: Re: [PATCH net] net/smc: fix NULL dereference during DELETE_LINK handling
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, alibuda@linux.alibaba.com, 
	dust.li@linux.alibaba.com, sidraya@linux.ibm.com, mjambigi@linux.ibm.com, 
	linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	tonylu@linux.alibaba.com, guwen@linux.alibaba.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, gregkh@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

The issue was discovered through source code inspection of the SMC-R
DELETE_LINK handling path, specifically the interaction between
smc_llc_delete_link_work() and __smcr_link_clear().

I reproduced the issue in a two-VM SMC-Rv2/RXE environment using an
instrumented peer to send a DELETE_LINK request targeting the
receiving link. The unmodified KASAN-enabled Linux 7.3.9 target
panicked due to a NULL pointer dereference.

After applying the fix, the same test completed without a kernel panic
or KASAN report. Normal link management and connection teardown were
also tested successfully with an unmodified peer.

The crafted request required an instrumented peer. I have not
confirmed whether an unmodified peer can trigger the same condition.

Best regards,
Zay Yar Htet


=E1=81=82=E1=81=80=E1=81=82=E1=81=87 =E1=80=87=E1=80=94=E1=80=BA =E1=81=81=
=E1=81=8A =E1=80=9E=E1=80=B1=E1=80=AC=E1=80=80=E1=80=BC=E1=80=AC =E1=80=90=
=E1=80=BD=E1=80=84=E1=80=BA =E1=81=81=E1=81=83:=E1=81=83=E1=81=87 =E1=81=8C=
 =E1=80=90=E1=80=BD=E1=80=84=E1=80=BA zay yar <zayy4699@gmail.com> =E1=80=
=9B=E1=80=B1=E1=80=B8=E1=80=81=E1=80=B2=E1=80=B7=E1=80=9E=E1=80=8A=E1=80=BA=
=E1=80=99=E1=80=BE=E1=80=AC -
>
> Hi,
>
> The issue was identified through source code inspection of the SMC-R DELE=
TE_LINK handling path, particularly the interaction between smc_llc_delete_=
link_work() and __smcr_link_clear().
>
> I subsequently reproduced the issue in a two-VM SMC-Rv2/RXE setup using a=
n instrumented peer to send a DELETE_LINK request targeting the receiving l=
ink.
>
> The unmodified KASAN-enabled Linux 7.3.9 target triggered a NULL pointer =
dereference in smc_llc_delete_link_work() and panicked.
>
> With the patch applied, the same test completed without a KASAN report or=
 kernel panic. Normal link management and connection teardown were also tes=
ted with an unmodified peer.
>
> The crafted DELETE_LINK request required an instrumented peer; I have not=
 established that the same condition can be triggered by an unmodified peer=
.
>
> Best regards,
> Zay Yar Htet
>
>
> =E1=81=82=E1=81=80=E1=81=82=E1=81=87 =E1=80=87=E1=80=94=E1=80=BA =E1=81=
=81=E1=81=8A =E1=80=9E=E1=80=B1=E1=80=AC=E1=80=80=E1=80=BC=E1=80=AC =E1=80=
=90=E1=80=BD=E1=80=84=E1=80=BA =E1=81=81=E1=81=83:=E1=81=82=E1=81=85 =E1=81=
=8C =E1=80=90=E1=80=BD=E1=80=84=E1=80=BA <netdev-bot+sinfo@kernel.org> =E1=
=80=9B=E1=80=B1=E1=80=B8=E1=80=81=E1=80=B2=E1=80=B7=E1=80=9E=E1=80=8A=E1=80=
=BA=E1=80=99=E1=80=BE=E1=80=AC -
>>
>> Hi!
>>
>> This is an automated message. This series looks like a fix, but its
>> commit messages seem to be missing some information:
>>
>>  - How the issue was discovered, e.g. hit in production, hit during
>>    development, syzbot report, manual code inspection, LLM or static
>>    analysis tool scan.
>>
>> Please do not repost the series just to address the above. Instead,
>> reply to this email with the missing information, so that reviewers
>> can take it into account.
>>
>> *IMPORTANT*: If you do repost (for other reasons) - please include
>> the relevant info in the cover letter or commit messages.
>> --
>> The evaluation is done by an LLM so it may be wrong, if you think
>> that is the case please reply and explain.
