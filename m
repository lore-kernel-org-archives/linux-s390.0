Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059698;
	b=kj4twmUtcHbRa3LVrYOZ5JFdrh8Cb3vCZu6wyTJli7PW+KrOiCMraQMUL8rXGcO0R9yU
	 fyLyL3Oy+gx43L2BUxaxvy6pb1FViMYeu9ZsGSzZV0QuanmYqBcec4aQ3euL1L2j9aGHi
	 6wJ2ZyeH2ADp9Q6E9whAaSOiS0ucodNDRBvou563+rnsoF501oPh+WsjnKa5rQE3APUqJ
	 EuA9MHipqctFwkZHFGZaHDBGYJClduTwpil6yEJ7Cv9xFshKCPxsUNSBN6GRo+HXQyqRB
	 ad05dmqf9U3iu/lhQcPxQrN//mQVnDHPMRWIVabKUnGY0ozlWE1F6e8Rwd0ftKZQj+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059698;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
	b=KcalIPP/ifJR/j1pjmllRaMyxo7+VLThehQcoW6Si96HR6gFvniI6/GeqhH5uEQ30lqB
	 AXz87CveDO0i2z0lD4djnJnkg3Fpppa1SP1MUd++J4EA5zG5QmuMdlJs9VRucsHF2S9Lq
	 C5tB0erZVU+YBChBePO48/op98/O5ATyzC2L942T/sM7sDbeBoKxbzI0D4TLUa71SH4Ki
	 K4aiGlJQ3JxULykD7Tg7pAri3GmAUSMRpFB8EOD36M4LmqMh93oGYfjrFQG/KO6BF48T2
	 r1adsfKqDM37k6/qw2PXEjTfPKm8nJljvGJediin4NtImcnwGVA5Qy7tSReRwvlxp6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NjOGgWsy;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mtdotyf3;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950D5606A325
	for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 17:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 950D5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NjOGgWsy;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mtdotyf3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796059696;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
	b=NjOGgWsy3FDLgVpxnu4mwB64yqXpQQi5GXZb8G66/KCndvPYC40W+FFcthcNZU9tF7J6rd
	EDoFJCXjxm/3b1FsXL+wSQ+GLq/CQpk3Gk8/B6F8uGI+Fw2IOj3DdhV6bbMb927mOMKClg
	gnivjPk2goT3FrseKfgSu+0HxvnBj5k=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-683-8XmUg1AyMDierBz5l72KRA-1; Mon, 30 Nov 2026 17:28:14 +0000
X-MC-Unique: 8XmUg1AyMDierBz5l72KRA-1
X-Mimecast-MFC-AGG-ID: 8XmUg1AyMDierBz5l72KRA_1796059693
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so66936125e9.2
        for <linux-s390@vger.kernel.org>; Mon, 30 Nov 2026 09:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796059693; x=1796664493; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
        b=mtdotyf3Kyf/y3U3M+dBrSXozoMsyT2CjdS4iWz/jNMHTULvG096IvfxFjipYMckn2
         9gtUtDd1JlTRVkIyegampkTc5mHYIofk9vYigA/ikkkdJEbzGBmgvPiiaqPcJ4yD/aTO
         1zvTXoJjrcYRA08Xtggtx1nGn0MGxs8Nox1LKPuSnhzIKSQsQzbPFUl019nVoNhoXPt3
         SfJjD9H4MXoVTp1Zgwcw8tOe7hfXQHLB8/9KDB7vFT79kovZ20WnkUm2fXYUPjyUbEHK
         bCyqy634KMrxYrm4a0dSPp0p7redsFysSUPJHBCWHBhOsupyai22g6qbIHwyr/qUo/PL
         VSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059693; x=1796664493;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
        b=J1iEGxTJtrktoGjQAbIDKjqJPu4h51QQsvLx+qacQffLdhyufXx/GZad2vCKbKCWcX
         xWMV0u+waX7JF+dOnWYF4RpHTSItfn6+i5HwJ7pm0NnxQJR6drn4lsnGxU3MDVHKPT9c
         L+Dmu8UruIRBWZLGh+mPF1rG1+d+pqgcXMxk93c61DKYnTJq1zA+6+rOS/Lr1wDl7F3I
         C0f9r5GED/hxZDHEiFTpFXYvjhIeGRS5K7+vFcZZIUXFrjsg12fpsKEQyvERpNw9RPeH
         L0j3SRcRxftNzzGg5vYbPowJb+IOS2whnb5VI09QreJvxNxhT5M6wnXJXQqKNJx20Fuv
         Rp9w==
X-Forwarded-Encrypted: i=1; AL+hErHRR4I1Ss/g210hOTn3S54x8SpTkylHQ0ZiAv2zYbAtZ9JJAVHbPKseiM3nGkM5S4+khBS6Br8XExQ6@vger.kernel.org
X-Gm-Message-State: APuU4Z+wJU78WychGhTQDGcAfU8WhO52i0xdmSvZnzg48+SdYepccrpI
	CvQmltipYpVXWZCoUi58Pbh+YrHndYKMECyiXtpZ/oGtTzHsk1g9wysKLopo/art/dejkKOCr75
	yc03FqY4x8o4Yqu0TURkCQ7Xlm4Az1ObR7pm+nHymFhsff8r8ykaqieBumZYRs+0=
X-Gm-Gg: AZFdTZcn+22apajS5ReC9RZ2400Q8Yyij0L77NpFqQmORQedUDWj6Qrru/bt3ZOn0ft
	9gOKzj05t0OXYsq2gATxlt9sCaQ4RamOYcVlLolhpF0Tj8jQAoSiuuVRqjYtJxZM+V5lfbWTbQr
	pGQmichQZQ2kzQR65ziyYg8mnm6AgcoGW6rHbcaLP/6JW2FAQAjG/TENKcd1awYyXOvJXteLnVF
	x+uc6jzszSboqv6L+7puETzketjiTb2oe/5YZxswm6ECIMq3yD1EIwPhkWm14d9kfCbKt5aBJx9
	9VW+NCQHheKM0K3jzk9UfcHp+1u+hz7E2qYrkBgpRd1w0NQ6DwcQEus9oo5gs4t8GqNCNdvIGem
	KlnftS6WPJokxgDTO0XN2ChH6kQ8EZNc+7+g1wcYJcfKdMzP5ZdDZ0W9ALsaAGPGZl+ewDZpQfE
	l3lt8jF4NjumgHJ0n9aDDPuhpiMJw99I/N5epkTsWSLRMJ
X-Received: by 2002:a05:600c:1d09:b0:4bb:6b59:aac3 with SMTP id 5b1f17b1804b1-4bb88816050mr720575545e9.29.1796059693465;
        Mon, 30 Nov 2026 09:28:13 -0800 (PST)
X-Received: by 2002:a05:600c:1d09:b0:4bb:6b59:aac3 with SMTP id 5b1f17b1804b1-4bb88816050mr720574685e9.29.1796059692963;
        Mon, 30 Nov 2026 09:28:12 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2052c8sm66447421f8f.41.2026.11.30.09.28.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:28:12 -0800 (PST)
Message-ID: <73a9742e-1f4f-4ede-a389-eb1601525927@redhat.com>
Date: Mon, 30 Nov 2026 18:28:11 +0100
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/smc: fix sock reference leak on abort_work cancel
To: netdev-bot+sinfo@kernel.org, Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, hidayath@linux.ibm.com, pasic@linux.ibm.com,
 horms@kernel.org, tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
 netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org
References: <20261124073602.2341904-1-mjambigi@linux.ibm.com>
 <179550622759.3294.11500155506194750683@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179550622759.3294.11500155506194750683@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 08:43, netdev-bot+sinfo@kernel.org wrote:
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
You need to answer here: this patch could be net-next material depending
on your answer. Lacking that we will opt for the most conservative
assumption (net-next).

/P
