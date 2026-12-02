Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226545;
	b=cAdS51ZlPuCnEsiU2O0K6P/Wd6wXSf2PHwQN1p7CA0dfeDkKss9V6oKRLyKLw/GCdMct
	 oIj/x10ytG6BZw/eBZ/NVqgDleMS7X8+57OCMcYFbMaT+fhuvSHEC1RoB/ffy/+gKHTkF
	 L07mC8iumyWinZa+QNRnEqBD3/8EbhPGsnAais34uPL/j4dqk4sTzqhJCRjqrM5R5kq+V
	 klLzmanfG6H90bLpe3GdIW51zYXyHgw4Ka7yr0Qxuv0/VLLmPbZ+xB37MVMXFAY56nbM4
	 4CrHDo/zg7XF3RsgR37RfMn/9zOdDBEdBby+sN7869wJxCNaxDE8UNEBy7Huq0R4pvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y4EOOkVBWCitv/6EJ1dkAjm2wyqqcD3CznJmOhNxdqE=;
	b=JJlxrTpBYoOnQMVth47eA26GrREpTbO2dXq64R7GsLVM3hsZTdRRwnjZCZY52g54ZZWN
	 XZwwL7z7u0OFJzOLualMyDKm2Q7a1R1rGfhVEEP4Sn+GqeMSp+0CvCHngDBLF65TVf50H
	 YD/RrlfiEDxrbuDoEITj6Oui+0Jx6uTquh05Yj6xR15ZpLRcJMAjQZkHcfkn8D3oLFVDf
	 BCJBRmnqR5N1GtTEhEHX3NqCxLXfwld1DvvmEdngP1zNmgUpeHQIZXD88/cB9stEnvFL3
	 99Dx8KQMrZn3EPF11Rz8gndtEBqoDaBCpCtlnIGUwzGPi5nt1NtY/119Mj3F/2087Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672C5606A31A
	for <linux-s390@vger.kernel.org>; Wed,  2 Dec 2026 15:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 672C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92116a3ef3cso147946176d6.0
        for <linux-s390@vger.kernel.org>; Wed, 02 Dec 2026 07:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796226539; x=1796831339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y4EOOkVBWCitv/6EJ1dkAjm2wyqqcD3CznJmOhNxdqE=;
        b=JmaWZGUcAoJzBSxEC8JQ/go3sh2Tn4oPiJF+ZAYnZQ9aWor38oU6uo4Gd5QnlB37YE
         UEBe33Pn8Y8/LusCfcsLaINQRg0ECExvrFgy/rVY3N96YyibNtlEjszR3bb0lv1uGV99
         MKn+d68NWsCcYN6ecS2x6A3UpgCTmXMYKaMlKDAd6pWrI3kVaPvP34m7XX0cq0nNXc+M
         y7zzhG8AnDnyKFhoP4OuH28VKe0euCh010RI7Wdb5gS6G6SFyqyOGkhrvGtj6PUZTT6S
         gosjIT1RjhRmAlCDrtJWznJ9N8NpdFlcr7kBoYOBRm5jlaj/jakBPHdbdm5esIQszFmH
         5EAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226539; x=1796831339;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y4EOOkVBWCitv/6EJ1dkAjm2wyqqcD3CznJmOhNxdqE=;
        b=Qo02jsanc9hkfTPHmolYnqjBoYy4mkwuoOziKBy5IsHEAyoHUZAgBCl+4UM7+3fifb
         Z6713oc6aAzEMpaTfwdNs3uf5/qVeRnyZ5JwqyW8yNvO17M0HrYgLA/db3o0H7leCuZe
         /Jn3RIxv1iCwb0PIIF/MW3xAETz1/x1n0a2bNT59VW4KokPX3P6XGDn8fiEhaGtvfyIv
         Hig6xHHxAdE2RwsquDqj8OGH5Lf8mltn4qxSSOjm3yJbwVKU551weWmYRkDLNSgvSAWK
         DdybhRochWViCXDRvmsYtK0QmeCdH3xNvA+AfBBnIYRGKGhEStXNYAtJo79h34lSnRTO
         hv9g==
X-Forwarded-Encrypted: i=1; AL+hErEjm7uFIxVi2edfonJZFlh/kmTpZk/ycejCrgxpkBMXVIjplFskfYSV/noUEq71fBroNpQqCeo9N5fx@vger.kernel.org
X-Gm-Message-State: APuU4Z9cjXcO5Ic/+7NgESPMZeOBC7NAam1fSUTJ91HCsBl3IuUlb4YU
	aJtAeJz5bIF7qcqq75WZ8w9pjEtjGxpiL+B/P7HHydNDWOpAsnQw/i0Z0EyQOGIVISU=
X-Gm-Gg: AZFdTZda4TuSgfNji3WU/1a7astKSWG9jOiZZoSS8KMCW/BQ6VnB/t0DwhkS+DZHKLd
	RsebKgxYJ2bmugCO4pwku31gp+YfAI3uwg7go+9GIySb4O7B3QoMn+kxWOEBs8MA0mjB22R4Vh3
	htCWrx9rl9pPVj8WoM92bqgREHvyTodfCOBATi2WL1Ypaqtt9L+Fkqdq1PTVQqB+TPP/VfTFf3i
	+OHUMMvtv9/7Tf006kzdX5RIEXJd3YJ/uMjnNAofI3xOnxzpSM8xDpSkokMI++PzWFhoPf8asCU
	vgVPjmMUnTyS+5JZIobRmLz1QRF+fYmmxxABWllenVSZDXtaEXkiV9GauF6FKtkGW4e5/gYaUak
	htClqYifYEuIpduGa2I+drntP6uvA9BG5fQIvKI43EwWjqP0/WVgMZiAkTq4hJwYYZBygFLTXQQ
	EAr5gXTYz6dVApygVfnhqwTwQ4cINKLTk/S5RBN83tZxxxkVNLK9ukUhUj60LCh9eu2qfdYDpu9
	mPQ2HDwM2KtMQ/uttGa9KKWkAiTf3P+Kt2cee6JUiVsvV48xHbcsjMDbXilmmjMPEOTKaI1mAuI
	nvUH6PBZA1K9wbg2yDsA1sBj8PrVKhBbcsCek2DmpO2stMX5/w01CzglQU8NbhpgYhm/6olw5qG
	M
X-Received: by 2002:a05:6214:2b9b:b0:921:7c97:3f9d with SMTP id 6a1803df08f44-9217c974c0dmr442496426d6.15.1796226539122;
        Wed, 02 Dec 2026 07:48:59 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a16754sm351960416d6.39.2026.12.02.07.48.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 07:48:58 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>,
	"D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net/smc: cap ADD LINK v2 rkeys to the receive limit
Date: Wed,  2 Dec 2026 10:48:57 -0500
Message-ID: <20261202154857.41011-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1d42a8f1-bab2-47be-9a70-4ae63b9d7f8b@linux.ibm.com>
References: <20261128191730.30196-1-bugs@stellman-greene.com> <d4a8844e-9c1c-48c9-969c-f03696ace29a@linux.ibm.com> <20261201213155.65668-1-bugs@stellman-greene.com> <aw903Y4iowWYuz9G@linux.alibaba.com> <1d42a8f1-bab2-47be-9a70-4ae63b9d7f8b@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 02, 2026 at 12:28:34PM +0530, Mahanta Jambigi wrote:
> So please drop the bound, Andrew.

Will do. Thanks, Dust and Mahanta, for working through it with me. I'm
dropping this patch.

Andrew
