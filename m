Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796570241;
	b=W6XobPn1rYoFIyOEayv/QFwmjMA+phxRE0uQh8TP7bNQQfIAkLxstP4+e6tPgd8+RsdM
	 AndVB5aNYgK9UO7G582KEUQi0Lmh6opc54W+vTz/qW6K4DbqTUlduzdjh2sGrJlUpFeiJ
	 zWzmw1E/nB6eeKwhmIX52QF1mJ10sgZ+T0QvB9PBVK2BPagLWRa7B46leqgS/ZgF44Oqr
	 QJevaIOuDjbPkQa6GcmNUqOKfEbITHuT26m9iu1Xf0uB1mtrHNDjKeSDX9LcwEVrYkATc
	 M1Q3xG0eU2+rYjj0aNiv0+bSdOLKtv/5cyslPB5z2+HYFUCNjUI0CVFvo2ZrYYLxFrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=IoSC0HHRh+GubrX8tWkPNDQ8bm9ypy/g4Tbb/SzwrKo=;
	b=QXHnw2rFDelSebArTwdHznt1WzyQj9L1Hd53X488sky+Jl5jBwx68wyu3zGYJKyTmOQ4
	 yTCzgdIPml4ap63LK+ciqGtK3EYBCocSMd8gYSm8CUt9d0ubcqQQQyf5/MekVDnkLi+o8
	 FWECnrELtKzNslAs5waceCJZfZJo4zpTB9dSbrLcpKVtUCgw4f5JJ01eiU4g10Qnbc8uX
	 6CXylYWj7/fT3TKPh0/r4nJ5d0uAVOqAavGZedA8ZGTRAGyUWgWZ7oH5XLX6hr+5bIbY/
	 HDjZ9gRQtpyKa5xOiqG0+uVIb9Hut505V+xSgxXv6fPsqsK818g6Bk/aJG7v2IZORzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXJgHvP8;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910A2606A322
	for <linux-s390@vger.kernel.org>; Sun,  6 Dec 2026 15:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910A2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXJgHvP8
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f037bc348dso18488415ad.0
        for <linux-s390@vger.kernel.org>; Sun, 06 Dec 2026 07:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796570241; x=1797175041; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IoSC0HHRh+GubrX8tWkPNDQ8bm9ypy/g4Tbb/SzwrKo=;
        b=GXJgHvP8LBbwrBWMHKi+LVlf80UfJdB1QbDnuDxto17vfNrtTJyLOp+BKHPRi8rD/A
         OtTX8X3Rt3a3N4IgPFqUCQOllh2JHVPnlF3ikN+5bKXkKmATskEp6plH0DMNqOqQBadO
         3EhTrFdHCdsPxyCtsQbopfA3RpV8l4WL92Bx3AHitWcjUNK0J6yxealm4CTbUlIv6G0A
         ibIyDRShUqf2uaVA+0PJqt4vDNPyw3PJfW1QdBBcahlSmFkgnMi4y25C+WlOSFhBe5dg
         YpEqRwR6GO2t5DJqToLtrmYeDXP+OEuJ4SSeM6GaM+hUqQbvMtrejDxjKqicG6ygRiRQ
         0cpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796570241; x=1797175041;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IoSC0HHRh+GubrX8tWkPNDQ8bm9ypy/g4Tbb/SzwrKo=;
        b=kbLxUsK+u8qVoBzXkNXoFLE6kqfm+D4KvvEarBkPfdaHREjjOA0NgKZaAvMZgr2xG8
         6dVT17+GfjXmXijcTWmvuwRJp6XTPa0AaN8M1H9JqyXVoLBhknIjTVZ9lUBl3p1H0f1I
         yOaoH6QliSJraVjd8U/IKq7wu5D3Zio/3EIhUPv1Y13LA67u3nS0CH73sfrwlLg01Xs+
         eREq+DxU3furw6pGtho/dU9EGzYQ9+tG3uoNWMlSarNQa00otiQK75XrxqACBV31kZYE
         ijCqyQmPiRl1hrQ/KGEoSUA7lTVoN2rpDKxAYTb0K3U8CmykQcCGmX5k5QE3/RQ7CCh2
         HszA==
X-Forwarded-Encrypted: i=1; AL+hErEmepcbsjjIR2jKh5bOM5fO1yeqxbIwmvXeOgglbXkL/fE0xwn0OmbaN4wEdoYOgeiVMXvN6Vkuq2d5@vger.kernel.org
X-Gm-Message-State: AB4q+uEZAoulBOhFWq5TAojWdiB3NW+KeNnkwsj+tOeRl+l+dItyr3Of
	j7CgIDgjcd2qZw1ySb3zJk4Gox6V1O6eIs53FM44YrykJkYzNA8tlmfy
X-Gm-Gg: AZFdTZfFahEfyXHKWLNLXAD7Np/eWvlzndFVOjspJ3AmUiOfUC7iBYQqcBFMMNCBNwg
	D/uEarJvpANancpNA6AGgOEHO9TtyIuYCrnAfD53NEUL4I7vmPz8mDz5GbKBpvsHT1nCB7G6zxC
	3UophcxnJDiJDArD4IqqTwRyTLzLGtKiDFSFe14uokbNLGxuXKnylPmRG19Aa4QTI28vVvbSBc8
	N70druxhqaeWsV1eBEr5UNlQL9+ZosgPHzHbJ83lpfshDWGU260tHHX7xY6r3NyS23GL+U0mdo3
	a6/duAcLu99BUgHA3exHZikb8xvJfkZbusLA9PebfgMPHgrU/AxkqL3aVCDM9P1zvN5t0SBVyi/
	jMeUb84VD0+PV8/4RzOIU8qSSlZJjrPCtCmYU6sswcBesbvMg8g4HClxG/s1K7teqXOb0sHh6m9
	isEwfM7JmzOZ2oT8+8um4BYRJzbBBC5VJO/HEk8H12BocpG+cQOxA+Loyf39Y9fqSPudWWAa3Qi
	cK1dLum/rLlmcEbZEAdabl1QsdUVBLhAZ6sbOTrjtblJRP+rDQaDZrColguJjy2ukLtlVRhN0Xx
	RSahBYu1rli08EnhCg==
X-Received: by 2002:a17:902:d58a:b0:2ed:3c60:7ca with SMTP id d9443c01a7336-2f1ba1a3281mr77059425ad.40.1796570240603;
        Sun, 06 Dec 2026 07:17:20 -0800 (PST)
Received: from CanCanNeed-2.local ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ef36sm37010955ad.75.2026.12.06.07.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:17:20 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v4] net/smc: serialize clcsock release against CDC
 receive path
Date: Sun, 06 Dec 2026 23:17:11 +0800
Message-ID: <179657023158.87613.10037394445377927017@gmail.com>
In-Reply-To: <179643993329.3146.692765287538829589@kernel.org>
References: <179635082914.26472.6075133370101625319@gmail.com>
 <179643993329.3146.692765287538829589@kernel.org>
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

Hi,

Thanks for the detailed review. I have sent v5 addressing these points.

On the first High issue (abort_work deadlock timing): the analysis is
correct. Moving smc_conn_free() ahead of the clcsock release also moves
its cancel_work_sync(&conn->abort_work) ahead of the lock-drop window
that previously let a lock-starved abort_work complete, and
smc_conn_abort_work() does take lock_sock() first. v5 cancels
abort_work with the lock dropped in __smc_release() before calling
smc_conn_free(), mirroring smc_close_cancel_work(), and compensates the
scheduler's sock_hold() when the work is dequeued before running. The
same sock_hold() leak in smc_conn_free()'s own cancel path is fixed as
well. The remaining smc_conn_free() callers share the pre-existing
deadlock pattern regardless of this patch; I agree it deserves a
separate fix and this patch does not make it worse than those paths.

On the second High issue (smc_accept_dequeue()): correct, the guard
does not cover that path, which never calls smc_conn_free() and
releases the clcsock of a never-accepted SMC_CLOSED child under the
parent's lock only. That is a distinct pre-existing site and I would
prefer to handle it in a follow-up patch rather than widen this one;
the commit message already scopes the guarantee to
smc_clcsock_release().

On the Medium issue (tx reachability): the fd lifetime argument is a
fair point and I cannot rule out that the cork path is unreachable in
practice. The guard is cheap defense-in-depth against the same class of
dereference (and the NULL case), so I have kept it, but the commit
message no longer claims more than that, per Mahanta's review. If the
maintainers prefer it dropped I can respin without it.

pw-bot: cr
