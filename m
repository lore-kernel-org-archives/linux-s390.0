Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629555;
	b=Q4nq+8u4wU/DM3SjxKZ0FQCVbP52XcGD9cWDvzbB2cbeLaXAyRNwUT2YROZ7wau21OTJ
	 L16h7wkAFXud9PFIfGAvx5A/kFUVz0EoYTgR1zS6nyecbidhKDYFp1NVR7+FRwZSemXyr
	 y7e0aWhxLZpRdScZEaW7udWmO/natnejWoq2tbnsfy6qrMBXaqIASRilNU1M8bEBN6yGn
	 GdQqLjH6taam5WhiCxKrH6hvsu5IKmg9/v0dtP02GXodG9Mv0imxJU4dHUCMiv6c0Lp/6
	 mtsA2lyksNtAN2hlMiZIsPXouLQ2uTWistqEuoIn7iHrQYK6JPsZU2onq9ao9OUqMNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
	b=25n6T3GG568KZBGH3cHkopuyLscQpkvBTkYt7mmaFKzFiNb07Yq1E0fbxl+4yqW4SIRJ
	 3qPRyyb00nSfog86M6broLGOYLBXty335qk4D7QqAfWa/luuR1HNEx+bCGA4k4/brRRXv
	 lCc2feXcayuepwfPCuo2HlE1KsswjNXj+H5zczivVlK9iLSxd4zDLIZNmIyE8KeRev8dV
	 GQJtG054wF8f/cdnozvyR9tJ86FyZ70/qNfpTc+2n5kTjSOm0fgQcQwMY5lKeeRKBqMMR
	 z5ov4ynjKPx/jN2PKqyL2ZtH+PLpLrpfhINCw0fYOee2XnU42GOBn3OtTCMfQ2/iuSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=J3C2naRx;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E722606A32D
	for <linux-s390@vger.kernel.org>; Fri, 18 Dec 2026 21:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E722606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=J3C2naRx
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5235be7be9so345790166b.2
        for <linux-s390@vger.kernel.org>; Fri, 18 Dec 2026 13:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797629553; x=1798234353; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=J3C2naRxeBhulL1dLhRcuLL/esR7L8w5Ndl9Bl5eD9n74Whu1E5bOt2SvNDuo3rGg9
         ccLaFNxREWRVHqRdR/UyirDz4V0npzI/euyXD/Ki9O1vOZlX1bkWyCXFIhi7kxwqlsOo
         4IW8G4p5Fn/FyinBt7BY5IrUvh1HId+vl7yWc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629553; x=1798234353;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=uGXoF950BiHzOqXYygnP6EYmRRVh1eXsjXcWQGhh9u2EryUi6k+WSBEf/KVi4cov7B
         EE5DtViF9srI8JQrx+/EBXs21dkNJNuLAI9N5o6QB6LTYlBbbbO2CKDx6opXcdxULzKv
         37caj3Kz3cGxlGWr0GAMZa5M2AYiN8Pt6p1Kn+4OL3ncLOxGbSWQUaENu/E1ZhJ4ZpSp
         XjdMfKpQfCvYACkpkoJYDNLNkQyz/x3n1x1wmnkUY/aaC8bz2ma6OBlzefXHmqPifDbH
         CYQ0g2wTuYUwJe/g3eV4jW3Tvae4n8HJILwICMp7Gyt6FYRtOqyXiKVqvBpBI9xlXIpb
         4UTQ==
X-Forwarded-Encrypted: i=1; AL+hErFnc94Eahnh1Dkf2j1PsvwbSFVhMQtt9ICdj0Kqb5vKn/6jURWGMogX45EDDWSEaxE8I8dSFK/zYodN@vger.kernel.org
X-Gm-Message-State: AB4q+uHNDSftieAFGuhoa1rw7k+8H3FLq+iP+oCovVvHe8q2+4sNZe3V
	++esYMx1dKRKawI3l6SYp3x1IECWvSS7eCAUX1PtF1x4/IKxHrvlhGjI2haAMsySF4rm6cc9GkH
	d1NnVeOWovw==
X-Gm-Gg: AZFdTZd7+VQYeLb1ij4SD5Anem9yhIl9MLpFIH+9tuvApyqJ1tDIGBbKYlKozkhT3HQ
	5LWf/rWKmbxhBY6jX+w7UxvB4Ic/oGRjEuWu9MoUHB4XaLxMygdCsFoyqQoznzM60chT9W6aezB
	qZeF7HHpKsANSqbxTxFxhp6ot4UL/TRs7aUpI5bOdvxkIZS1QH5hS7NlNPx4GLc810tvZmF0A+f
	ZDXdQI3YtJ9v9J9FLancRYEeGStr65t530vYlhKXDlZ4JC3wXgm6ixbL7CuX+NJNwTjLKDN1Pj/
	trMzy3SrBSriJTdz4PWpLsY1qDk7heFAsHDJKLSHzVuTQxoJfYRvm8wqQRwQL09hK7gV1r0CU9e
	4CKzhGlVEzWTd0P9pdE1LmkDfm2uGqnZ98Fuo13x32qZHdRtgxwYiIq3T0u+IraO7ayl+2iK3BF
	yfutfLck4Ye1mT/c4DryoZRneOet7U1MNVvTyFVupL6f5S5m499/6bFFUk6DHFPprbD3ElTNbJp
	7kIweZx6y8J8xid67Ryh9WOprvG2W5XfmGw1EsH69TlaUto6acjhLniMpKWiNIg8AQvoOgL18Lt
	7dofaV/hHFfsfKozFGRBsOpJJJEVkBBZE9RNsB66z/X0Oe7jNNQFd2B78AFTH/ceS6vDY8ONQcE
	i/zhy4DqDJF4gW4lpaOzxXjH6
X-Received: by 2002:a17:907:7b99:b0:c56:8583:6322 with SMTP id a640c23a62f3a-c56bfc3b741mr300945866b.39.1797629553588;
        Fri, 18 Dec 2026 13:32:33 -0800 (PST)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com. [209.85.221.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm290083766b.49.2026.12.18.13.32.33
        for <linux-s390@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:32:33 -0800 (PST)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso461959f8f.3
        for <linux-s390@vger.kernel.org>; Fri, 18 Dec 2026 13:32:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGuI1an5ZJ+YpprZ+1V0lTlItzsfkuUk/Xel6qIRVxjEciuspgoZxDGAaeDKGQSUHGnPjLnRj7pdo/b@vger.kernel.org
X-Received: by 2002:a17:907:6611:b0:c55:8f4d:238a with SMTP id
 a640c23a62f3a-c56bfb6d884mr301170766b.20.1797629073768; Fri, 18 Dec 2026
 13:24:33 -0800 (PST)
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:24:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
X-Gm-Features: Aa3M54oq-DiUr7NryTE_EqPtk81NjhyN9a2Qm-RbfbKQCzHEVkyxFz70_Zha22o
Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	stable@vger.kernel.org, syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, 
	=?UTF-8?Q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>, 
	Kir Kolyshkin <kolyshkin@gmail.com>, syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:19, Christian Brauner <brauner@kernel.org> wrote:
>
> But anyway, I'm really done burning my fingers on this and I think it's
> at least worth throwing it out there.

Me likey.

I noticed one small oddity, but even that was minimal. I obviously
like the pipe lock being a spinlock (as discussed earlier), and that
nicely cleans up the watch_queue side too.

So I'm all for this.

            Linus
