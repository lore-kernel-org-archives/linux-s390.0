Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694937;
	b=knzHLOr5M7UHJd2871UACA1vwcwIyMjaKc3n77omDxihGF2F6AkPOfxxpSpK4uDzJkTA
	 zGMdQ+ZfC7KTwlU7vLR4s17cSfT/xbGE0yEhgsWBDbC4KCuJmZGzCHMWpGOUMMJgYfmNs
	 6kh/ZPaej9jVAhIsRmfcxycjDushkuIVDWr5KKhCTrDMORyFJPcjTBRaN8ytIDCpCYNXW
	 5plafXg9Nhlg44Q8n8Q0X7W7rBrigHy3BgVN4CmxTtZXKUG4onmcMtXrd165btrYq5l/Z
	 744C1zQWhJkWJmp+FkiWl6rh9v1zFpEIaxLFLdh8IzKgS4/vbLVtEkd6d1jzGuH3lTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GD5bPw1hpWJ0mMJFrtInislvHn5RUDjA2Qlwmoo7p1w=;
	b=ThQbqqaOIELDqoyPNH5tnfGTA8gx5GVgLmxU/gUlSfJz6MKDgehvgKZl+5qXVoJAhyn3
	 RLtDbhYOX/Kk1t72tV9Ej/29cj9qhM7ou4ce2qftTp029GopYoh16DwTufAzxUUNe3hnI
	 d9rOh0wjR6/Bn06k8uiMwJruVJ6PxOpY2ckx0VZVIdLSQ/U6UdjxZvICIS2lJymWZJi9E
	 tLkOwWXrcQeopZI+qB/HRGQydKbCmtlHKl9lpBfZ1or3TkIN4m0l6Hexus4JN8ta+th2X
	 dDoATvBNotYVyd/fwz8+3ZcHiYe3s2Qoxjoxlr+/sHVyjJUucquIwmQl9aNO3PSYPsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXEFIiRm;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914B0606A32D
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 01:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914B0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXEFIiRm
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1765583a91.0
        for <linux-s390@vger.kernel.org>; Mon, 07 Dec 2026 17:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796694937; x=1797299737; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GD5bPw1hpWJ0mMJFrtInislvHn5RUDjA2Qlwmoo7p1w=;
        b=qXEFIiRmOJ/GFTok2YdoFmaNAxZBXYiIAFVlxXUuPj+85Rb/RpkszPaulIe8o1CKNf
         1CoWEg9kh1gK36/sCkQ4OKxMM1nEyPpFSYygDx8LEu0zKTugUry3Ouaz5kgNiqZhz2rS
         bMYSOhkVEty67TRqjeW/QI9H8+LdSWp3TSIiZ9rilOTlQnjiQwsfFH5Y4RkNoTgsMhPf
         IMVlMP4IEUiA11nRjSkcaGPJN5Etoiz+YWHcff2Buk/4Nx0f/FXKLYvVebCe21Qsz6WM
         5t4G6r94CVRU+wxCXBQ7upljQTLZjyeWEJUQyIHHwzUQRLqe8MXm4ZaNatEAUA3Rq8c8
         Xj+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796694937; x=1797299737;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GD5bPw1hpWJ0mMJFrtInislvHn5RUDjA2Qlwmoo7p1w=;
        b=rOQNm/+GQkxl12YTa6XabJemlhTVtLrUggt3U+Iv8hNPBVmzxi8qvevEgEoEyH7fpq
         wHxXrwE/UucX1AV4LxT589CLYCK4PiPtuWBCVcPcVMjmNaEFCLd3mWMlRI6ZOabIThHa
         mFdiumz/A767rFbdL8RGCniUgVz7GEr3qQ9gOWTm4sxkiQ017LD3k3wjjJdQAty9UDXc
         fcPGCcvQJ4UpJrAiwMIJP7L+4UD6ZSzp9CovHDjv6INVwmZBPLw+/p7vdoU43wHwQJSr
         HhBsz7Uw1c05isgcRWbT3IQ2XJoPwgtzb50LAdi7UBiTQ5IJNY2Mn+jjG3Xb7LG4I0Jr
         ThOA==
X-Forwarded-Encrypted: i=1; AL+hErFRq++89cz5FOh2vaihH2gs8Ynx/dJeKc2+rHEwrvEbou6Q4s0VFupO4CnZPHnMTjkMxwpc/rcP+T2W@vger.kernel.org
X-Gm-Message-State: AB4q+uGDj4YIjyJvKfZl+w9Ti6QjNvsXXHBxQaJOcj3iC1K6SZtg9qlG
	t5xWTG1nyGTNHBjk5zGmn48mywzEU/+Mg2JxxKVDHq+ynrbTcGNRnIMo
X-Gm-Gg: AZFdTZdBzwQvoVBi7MJYFOoP5xOGzgdoDuZumbr+1rxjwV5ew3zlwk1DjrK05uxACph
	zLOWGfnjb5xdJEYEavECpPgbzwzDo2SSCadOD/A3uJOLAhVPqmJ3LlwcJvqEygkjGTM39GMqIll
	A2MM52J3LZaM0HnayfluYuiD8bkhHCxBQnYa5JgHJsoe4tUyDkDVTrn/4hBayZVSG+6vudwHRW+
	n6FWlKe+7uYdE1YjfP9WrR/7YALKmqEIUYV60p9CIcbvknPQuCV0p2KSCiyqaryjCZT8XQVSrpR
	MqW9nwcKwskKZRJLGmfsVmbfPaEw/K8N/2JHusaUTEG+IfRAWbovcSQS6M/zZSbejdzMOdKaZIG
	6CgM4Gj0t22ft0A4HtCHUgGk2O6FQDFEPX4+XFGMsKmWoJk7JtGixwjBq3vXGfhOcrZjNSyWCek
	BufrClHhGjGKGKevf3oIcv2oPwfw9qzbxDO/JJkgM4UCNJz2FL+j+f7mh0kpEZKWSKewvEHa+bc
	Z7tCBtktvFKGgx/GvJONQ4lE7MSkO/5YC+9wz8C63VdGnX0J21NMQzhW/5cYWXGJBH8YCfDl25s
	A8bXC5O5U5LsoTFk6Na58MvSEH3sP2PX8QRvq5s8k/zN
X-Received: by 2002:a17:90b:274b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b5e0600e4dmr10017866a91.14.1796694936804;
        Mon, 07 Dec 2026 17:55:36 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd1d740sm1573387a91.6.2026.12.07.17.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:55:36 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: sashiko-bot@kernel.org
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v5] net/smc: serialize clcsock release against CDC
 receive path
Date: Tue, 08 Dec 2026 09:55:27 +0800
Message-ID: <179669492767.12253.11078795235027202189@gmail.com>
In-Reply-To: <sashiko-outbox-254375@kernel.org>
References: <179657019280.87140.86612621177254460@gmail.com>
 <sashiko-outbox-254375@kernel.org>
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

Correct, and thank you - this was a v5 regression. abort_work is
initialized only in smc_conn_create(), so closing a socket that never
connected (socket(AF_SMC, ...) + close(), which reaches SMC_CLOSED with
use_fallback false) would run cancel_work_sync() on a zeroed
work_struct and hit WARN_ON(!work->func).

I have sent v6 moving the initialization to smc_sk_init() alongside
conn.tx_work and the other per-socket work items, so the work is always
initialized regardless of whether a connection is ever created. This
also matches the file's existing convention. conn_create() no longer
re-initializes it; the work cannot be pending before a connection
exists, so the move is behavior-preserving for connected sockets.

pw-bot: cr
