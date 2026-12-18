Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628343;
	b=wB7pBMu942Ut+XHye3G+KjMiFIUNzk00n/P8Q0aQbHeRuqjJuBo6mCa13Rd02QWPpkuO
	 XrWAeMhB3H2JzIFV1OwDBhkOT1BIbzXUNlT/Cz4RyAQoHLuLwq06lQO6GR30gMED3O2Di
	 hj71iVCIH1lEXm9rIQoLA1z6t8oEU6/ZZEKNixARSK+GiP5p5BN+Cwd96VP1g2fbZagpW
	 9rZSh38x7fwzexwVhfrQViDZRxKoqt7lvogSAGiCjOyWl5TBE9FLKEg94e3HctCZchXYy
	 z+whOPrcXT5H+/ieymQ73iRRGy/8rqp5rKQU9QWI4xQxALnWqkKo1epp359mg3yKVUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
	b=Em1L1xC7R8BvUaEsJ0YhOf8J9rIA6NP352bSddJl+iBtX/1FeXhylovxDyrkx3Oc/kJp
	 fCz/z27ncCnTYaPxCJOhL76MElAkH2SkRSdyba2ZWPIOUPYsnjXaaQWDaaOMrTnFi+Uv1
	 VK0MWZAtt4bQ0o07FUgAPtUysIcmefnyCU+A6gWW/8PqRrBEDxxSMb5DRM5wy6uFGMaZv
	 KtHAnbZjVsMxvmCrGYx0y7CpCptKecYLD/dbWRxnrGLKCQJBmfjrQae3MzVo1S+PekHDd
	 cnNDnxLG8Dtl5z8C/Z5H6xL8qhmoD6sH9oBqIiKF/4kdFue1c0XvGL1gF6Vp7VfKT+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=M4vqcoF3;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B145606A68A
	for <linux-s390@vger.kernel.org>; Fri, 18 Dec 2026 21:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B145606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=M4vqcoF3
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c559e9bf774so339601166b.2
        for <linux-s390@vger.kernel.org>; Fri, 18 Dec 2026 13:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797628342; x=1798233142; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=M4vqcoF3GKNLKXlsc3XPGNICCrljFR/0NPBglSTDOJ5xJGD30UZLTA6ABvludtd7tr
         lce5JHK2SRPew+jPp1hytZ6YFrZN8oeVTmEs0t4Ab94LvTCVrcU31Uo5oHTEKgDWdtwn
         Tn4lheUyVKbFN7WsLTV33P4c9ALEEhgVdDQHg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628342; x=1798233142;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=LUdEyWXE9hxGBB1Ce63iwJ8a04iDhJYueKzjkKwAWr3ez6UcCkFjMSxzAKgEPLH/GZ
         UaDBi6Fo+Aizjjxkdq4OKJEcOzqliTJjMX2v5Y0b+Jfoj7Sol9dgseuuW1vbpAJis5yA
         qSDcD5n8qvV6XuasH0DEMhwbT8He4DGsrBu/qzcgtuE3cqDKodeVzp3asXdwACumZ1Jm
         WqyibrQkORPos6l8jfZnGvjeqfPr0TbWpHPbqZENuQnoQl9XVMGTQTxQbs36zrROBVg7
         GVZBrMTWrSvb0YT72ISjmxQ49C+iF2ef9Jd+bRtWVlyszcNicgy0EeGUZce3+HWG4RkF
         7h3g==
X-Forwarded-Encrypted: i=1; AL+hErELAPT8OenegEUuDvS9/HC3yrUW7l1aH+IeQGAMXO6SZCN2yjXWZmdd0ONl85NWMEecJ+mjWHdwsPk5@vger.kernel.org
X-Gm-Message-State: AB4q+uHiiteaTrfbQsHIA09HMsWFO5DBsA78DC+DfR0A4V/GF4uSPmaS
	jExU1bjYYFl3yE+PsoBQ6FwpQ8KIDtIZf1+tQOmUfxWI0Hva6ZAWkw5K2+CoXZPCHMP7zRQMJX6
	36+jj/0M=
X-Gm-Gg: AZFdTZetHuyoP9GGOlT4cQZII0W3vnO0+w3qjfqC/qa/jvdiYpVAoXNXgaDpI/RpW2y
	AUUxGO9/qSUY9HHIOO6Lc3gp63n2qPc/DPS+YoO2XEV02WzUXZyJnCGPu02FEAbnBdgE55Ot4MZ
	dyGUnklWoldfqn/Q6C95uNZ/xBbwzc0Ju4T4XFfMyJbP+XV6yxRu+DzsRcF1cd+kJDRZ2dJ2Xd3
	hDCqqbXcNmM8hgNWuwnQ588c3paIYsI1W8m7WvEVGtcG7UmiX8jYw4uUevGSiSEzIhhVaoIVe3q
	GgSk9bif+pZYNQejiUN2Wr3RqJlBniHrCeZeX4TbK/gzxrgRlNBnWFjqGcja9Of3cgO+NSk1mmy
	tvpSu1FPITRXecIjncDy7Ylsi8Txs3tpL2lN7OYDuOdtMZ53H9vhFBa/KiQcE1OKg922R/t0NYq
	IfWNa+ljI3fvhgW68sDoNgp+OcVKBzubIRqZlXHUdCri9kUIbal9a3s6h52MYFQMqHxJYxxz0oc
	N8dYM5gQPw07veOBEUwnElAutYc52+VXm+Wowbmr3l5u5cffYTSklmN5u86KFX1W83KYLkUS2jh
	lqODEuHitCEiAK04I5yC5d81ojpa5OQ8PnUTUC/5Hi7EDkphjNb6PfQd93cq9mx+2Fl1FUfqigR
	oWBB71uDeUzr69BFyKaZGQHR3LsIAcTo+Hk5+HX2QUjNhLw==
X-Received: by 2002:a17:907:944d:b0:c55:416a:a906 with SMTP id a640c23a62f3a-c56a35bce54mr505296866b.18.1797628341854;
        Fri, 18 Dec 2026 13:12:21 -0800 (PST)
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com. [209.85.218.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e9083esm297910266b.18.2026.12.18.13.12.20
        for <linux-s390@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:12:20 -0800 (PST)
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c566eb60272so404063366b.1
        for <linux-s390@vger.kernel.org>; Fri, 18 Dec 2026 13:12:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGLRQD71c7IH0Um1uqcIbLq0fO9ZTXcN3Wjf9mddliMOBjCvf+ucsYNdv36rLN05kaBuSK8+07GrLwh@vger.kernel.org
X-Received: by 2002:a17:906:99d2:b0:c52:701c:eab3 with SMTP id
 a640c23a62f3a-c56a3781140mr474633766b.43.1797628340420; Fri, 18 Dec 2026
 13:12:20 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:12:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
X-Gm-Features: Aa3M54o95HNiAYG1zexdfcRGdsuHP8w27qUlDj0SQ9b4LELZMjN_mhH_6d3haMs
Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:22, Christian Brauner <brauner@kernel.org> wrote:
>
> +static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
> +                                   unsigned int end)
> +{
> +       /*
> +        * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
> +        */
> +       unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;

This reads really oddly to me.

If you need to read the pipe head once, then read the pipe tail too,
and use the

        union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };

pattern and get that head and tail atomically like they are designed to be.

                Linus
