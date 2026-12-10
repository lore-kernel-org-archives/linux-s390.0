Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796922157;
	b=Q93dUXa6XpB0wcBXgSy7r26Yl6eP49iVoIXQZbVdSh/L2odCc1pJtpeq9WsH3Dl5zqQb
	 GvPvRqvSouqX1ZXPIKMyqTln4OEdkjFuYJv7N7ernc2krr4+iq8T9N9v8MVk3yFYjTRY9
	 kjLNE4js6S1eQOc0fr/24TVpZWdgHuRymuDfTZAVo17OTSItaFAPdAIB5KWICMIDF/dVh
	 13J8PyNhdJxm6PmENcQKAEYl13LuUjYQyhJuUA8d7zRXjnHKRlx+RRYrWBee2sMsyvKiz
	 a5KbA8MnjEx10pPsA8BdWjwLO2LBjv9mRAXAt4gb2pgCaILQ0GK4DXojHuaiYCEnUDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QMR3o6hHKhIkbn3SW1JulXn6VvZqIpewipJkEtSXGKQ=;
	b=bQ7B9aLfbYNkJ9uJlaBjNjRcn9u6imJjXduMba6W9EUgnPyX6w9xbKrDK3JgbPni3sdc
	 jQ8zvQbeAphTCkTUCQx914IQ9j9aVk5auCaVQ6WfmhzOEDhn1z01tDDVQt53QHTO2yFAB
	 fE9xQY6t0Yy0NF9muKgsZqlttE9Wwi5vlMzspXUi+eCfQMhr9Fzyp+z7PFAl1/NT3Pk+H
	 Z7rH+87SVjuNLD8096x37su4FogNwyMbKRfDlUZAiqySSloHe+JcwbhZ7zJs0Rbr4ZI4Z
	 RCCjDfLlar8trzhYgtGG4ulHCfniShow6w524rHJGtKHBjgHcyXOIosU2TekXEiwESg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m9o+i5ez;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720A0606A31D
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m9o+i5ez
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so117858c88.0
        for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 09:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796922157; cv=none;
        d=google.com; s=arc-20260327;
        b=ZE20CIaw1b4o6cj3VIV4Or0oGlOBq7KVE7hS7MnB0rhRRC5hNJTT68Mf7zyh+2GU98
         iMS5NBVxuYfoFshbnPTHhju/Xa0UUW5qhZcASR+A/jSstrrfbO9Ir7LnXkEKXHTLbATn
         ShGBCsLZlgViLrAG+GVYnFuUtwajIuQMGzsN1XzSy9jAMzcgB6svODnHhPX5J/BJyE9D
         6ARjbuiyghvNR4hoOBc7fedvLsnGhgKqUoVfc/JgaFdoPvR2gGjY4jOwYGscUCRnMG0n
         EUrTyQeCzeDCcZFzoVFLkcBbMrVBq4orAk8Bbi8YCk1Tz8MLWGDmzXwCSll9S/30cLip
         SJWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QMR3o6hHKhIkbn3SW1JulXn6VvZqIpewipJkEtSXGKQ=;
        fh=EdFsLZr1bUdczTP6tskxy6CDg3tgisHAe8jwYKS3Fww=;
        b=XRGBDprvrKtWt6JuF9csJOOAZxmmSiVfEE5hnkl1JFrgK3fG/AhNVspka3qwr/pvYn
         Ez923highrP5CB/A6tpuKVL9fVAv7kqyVMw0TEOfgqkFbMpywxbb9/xr5sDCPL50Z/Qk
         Kxk8keJ0cBLvHcX2E4/Yjb/Pe0W+WoY12vSnm5jxAtbPfwK0qZ1QV//4usxwSfmqPPUf
         PkcowRN0iS3+1/5Ovkgze3NdUH/xj8f2L8gd3Q0mN8X1qjiEdO7s1PVlav/QhBfcMis/
         LbNm3sovNKKiA/uQgAY1rwa17Sx7xyYkJXDzos8Q5SQnpFl5qPeO1Qijv4jxYLKgfKe+
         nFCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796922157; x=1797526957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QMR3o6hHKhIkbn3SW1JulXn6VvZqIpewipJkEtSXGKQ=;
        b=m9o+i5ezFePP07RyGqW5E5b5OxjA76ZghhykgW2WrLF0ti8++ds+RMFhcgVf05ZqTM
         H7A9mnxOX5Upd0GXpPX1wRJb1/XdaibPhcKPt/RvD2EPjxR+2LuClZIvzqYBi0QqSy7Y
         r3obxWp0jVEx2Nho0aayQcjNJFMO8sQWrUqcS9AAEahlmWjXXt+NKM3DWRes1uOeN9Xb
         nVxMu9YmCGWhyIjh6Tf+gGITWHp0wErTGS1SYypjByG52gFv/0hR4ubA8IjukygmFC1O
         Db5voOvMNWPABIQUoBShlcVhy4U+NuVofqUDC5B/DBvzbBEHILaV2YcFS4dDkgxNCiNi
         X/+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922157; x=1797526957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QMR3o6hHKhIkbn3SW1JulXn6VvZqIpewipJkEtSXGKQ=;
        b=f8QMSpv9eHeDJlkWow41EDIxrWZJ+p6ocwJY5b1pgromOhmhRqfBwc3uW85qsga4O4
         n8PKU34/7QUSqLjFyLnUPGh7xm9rL/q12H7XZHIEFu1gJrIy92Un6puMIor1mGGBpVUj
         u+fy21ETIxr0OAehYEQCsjBOe6wFl7C//1SvAliV5LlwjSDqg8YJia8s0MObdqs3+ao+
         DQ4mebs6ytVdA4K4Pd6dL2Mna/rFOAUDB2+mj16uYOTGVKYDyTwiqYpXiI0eI8JQChEN
         n9g7XIeGSbfKwdN/4V5cP9pu9b0sl0krNvODRIEO0U3TAz/z2cUoJt1BXKGVuLmsfwxr
         3SPg==
X-Forwarded-Encrypted: i=1; AL+hErHi2AOfYQka2N8/o3DJijO57s4Dxy4mvOR7GEmaCPVn7ptyzhLq4/QX8emq30cqqlgcP7bwF6c+9GoF@vger.kernel.org
X-Gm-Message-State: APuU4Z87dpI8jBwiwIteoTCYaF0c7cbuROGDAcPVNiz36c5wFb6AdN1e
	MR8ayuJmoy9jhqqf4DtwQutTNW3nfe/T33qSB7reeRVzUiiY7Hzgq3qDHi7J1J4jb+Dr4ONv3Y+
	k1L00r2s2kCgyosm9FFddlUUoEuXHrjyCB4nC9JjE
X-Gm-Gg: AZFdTZd3q5VSUIv3PNZzwbcdeKVPPKQO9qteRxSIVJaHgzsoRXNxrAHF2NOzfKDttyT
	EklLCLJdXy2anjxEbqCkq2R8gPKeOc73BZrOqq28US59EWqrwAlJhGHHiFiRsS3J+g7mf4BLJZ3
	6RTV8ol93wCl0tVjc/vodwk8OzfYSWEEjhNhjHOOKHmAYoaEm03eppQyC375nCcgL/GzVj33K+I
	2UoZDEhk43tMJJ3qfqK0de7MEEjXdKnODR2E/s6nh605is6VuuzQUJBP+0tKSqyFJ37TcFhaMxW
	Y6TxqO9Sng6RDS+Wuz1lPV+a6q8oWuDu+8HQqeoX2YidGCtRhhZ8bFustkeNqS02K/tV8iWYjHL
	rMa1AWvgXK9v1WiDXJYFn6Cr4xG3DpWH1PgXfMSinLo56/XWcCUW7wWBN3OcCCUow2EIwY77L24
	xdlnB9u6gwZYOcWw==
X-Received: by 2002:a05:7022:29c:20b0:1b5:7477:ff7d with SMTP id
 a92af1059eb24-1b614dba885mr191330c88.15.1796922155707; Thu, 10 Dec 2026
 09:02:35 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111092231.2027735-1-arnd@kernel.org> <CANpmjNP5p-N6v=GiETYQMxgRMsOgKOdUjDCxSHj-6=pa4NkA8w@mail.gmail.com>
 <20261111102314.GM1779021@noisy.programming.kicks-ass.net>
In-Reply-To: <20261111102314.GM1779021@noisy.programming.kicks-ass.net>
From: Alexander Potapenko <glider@google.com>
Date: Thu, 10 Dec 2026 18:01:58 +0100
X-Gm-Features: Aa3M54omxKVwcFoebPxn9D28DYR0CVRK2WqbuIbL-wIuQPd2jtF6JmIfwJl-mvg
Message-ID: <CAG_fn=UwSxRK1mHrHm2QJTfpJc8xB62vJz8XSVZoeJ0kBF2o6g@mail.gmail.com>
Subject: Re: [PATCH] [RFC] instrumented.h: mark instrument_write non-const
To: Peter Zijlstra <peterz@infradead.org>, Arnd Bergmann <arnd@kernel.org>
Cc: Marco Elver <elver@google.com>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Aleksei Nikiforov <aleksei.nikiforov@linux.ibm.com>, 
	Andreas Grapentin <gra@linux.ibm.com>, Finn Thain <fthain@linux-m68k.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, David Hildenbrand <david@kernel.org>, linux-s390@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> > If there are no warnings that appear because of this elsewhere, then:
> >
> > Acked-by: Marco Elver <elver@google.com>
>
> Yeah, this looks sane enough for me too. Shall I take this (after s390
> acks it), or do we want to have it sit in a CI first?

I think it's fine to take it, but maybe we need to spin a non-RFC
version considering the Sashiko warnings and Marco's comments?

Arnd: can you please also drop const from
instrument_copy_from_user_after() so that it matches
instrument_copy_from_user_before() and instrument_memcpy_after()?


--
Alexander Potapenko
Software Engineer

Google Germany GmbH
Erika-Mann-Stra=C3=9Fe, 33
80636 M=C3=BCnchen

Gesch=C3=A4ftsf=C3=BChrer: Paul Manicle, Liana Sebastian
Registergericht und -nummer: Hamburg, HRB 86891
Sitz der Gesellschaft: Hamburg
