Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658777;
	b=IuUqsiGHQxtVfgcTP9jgMxkgC85lWnMg3mw2doUr5OIHf8L81M/Zrm27JTeBemHjvYeD
	 tbEyhd6C0zhn2rc/w3hkTBU7qj9R7hyi56S79XqqXUtj2K14EA+KWS9lHWd0s/Bq4g6rI
	 4SI+L+1l+mF75RVQYHkpU2ziBfd1Y/o/HiEloBF2eTCl6ls42m8VQPGIw4Q5264bOp0EB
	 3PpmUpaz17aE7sZEo139kFkQnB7d7i3G0NlLdwU7zzzibTzI9bnLQNtnIf6Wyh4OmyDEN
	 jh82jlV22j4rQfDa2XlaFFplVn0wdS2ytLc0Mv/SyzxMKPjxVSOHz59GQXJ/18aV7Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KIZRWS5pMLfx4rHy6g/NVm9e9kDQTp73pZ4DJIjPWwQ=;
	b=LrCHa01JPW1z0pOr5YW5BshxAdOA1wcNMKJHxlI1NCfETLdqrWfVGTMzdhgxl+zMCfuk
	 OXX2yYoNncj4JmBU+brdqs+ri4TLPCEffM1ej3Gd51+JYKpIMqYkIFkPW/au1WdZNLzh8
	 0TtEX3PFp6Jzk36aQMXhSNw4TLPNW0vQmoD8bPd/dlaqTvq3Zx8LhQBGZD2i35Tjv38s7
	 lhHW7eI2tepvXJ3tmcsQY1JuuvEQjbtizAY1dV5Q3AjtPrp+tAPJuawplhrnAhc66dI/I
	 1v20ZYckvewz6vAOTNNUMPwnxzmFIqmXbFUWUYd11jL/FmjoUFYzCIBkFy/r+AuDgsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyMZSYIb;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF58606A32D
	for <linux-raid@vger.kernel.org>; Sat, 19 Dec 2026 05:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF58606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyMZSYIb
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55fc7e8596fso31964771cf.0
        for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 21:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658776; x=1798263576; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KIZRWS5pMLfx4rHy6g/NVm9e9kDQTp73pZ4DJIjPWwQ=;
        b=GyMZSYIb8zfHpA0JtkkqDc7ecX2zMn4UFVmDTgbhh+IU6zeowFbvBSPYEQRpoGmwWr
         QN9QlOsCjx4/dmsztjjTEKJwoZlf+MZVHq8ZgDuMfn+LDvP/Z4R7JRs6avFOwdbmVMRU
         0Obr6Fs3P2BUWufgY8YiKdeWzaLXJxKUqLkmubWL0D5NDNB4XCZUR+8OgEnglFfvikXk
         u+L4tWMsr21nyS8NG1Lrxbs8OkC/ZvUYj0jO2ZwVzDgnphxmyTZ+W+U0kJxqSXMIdHuz
         Adb/uIpxi24HaU+SPwQ+v6wnYtmanTCVdtTcD5/TN0mLBOweV1J70hvKH8kTD3ilN40I
         bD2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658776; x=1798263576;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KIZRWS5pMLfx4rHy6g/NVm9e9kDQTp73pZ4DJIjPWwQ=;
        b=BWVppC+igchzBGwviBJ5Trl8ddBk5RlOMNSXs8F2/X5wivnylBSH5tqHZl9gRLgD9d
         EIDAClUzc6wzyzs4aICMftMm3Qt7UHtRqLoYEh+ffwAjH7DsX+tQCqbKm238Lxxi8arz
         M/GTUKT7jqHRILq3SxwpOk6pBWUZfR6grSrd9A6t1hH0x8IVYoLcaUO+ygo+HB1TMoFE
         NC4lCbb1D7T6La3Bs2QQ/CdFs9KnDXWl4iCPObyIVoTLtGW5+3pCo7UYJdi2q9N/1YI0
         xriQD+LtoA3sUkZ9+bO15Wa8rvaR0AAZbwv2ejEyNXe5vfm/swO71PejWzkc/AFkA+F8
         qSEg==
X-Gm-Message-State: AB4q+uH/0qYkTu7l1bpDSXqh4hXSxSKXFxDr1Ljjod02svDqZ+hcpJMF
	JCJNzYweD0mICFlEG1T3Yr81PsyzXROSYN3v59c/T8TwwPjfV3ZchBaFqkRjDznXrEsjyg==
X-Gm-Gg: AZFdTZe4weOJLdittMHARHbIj8/2oNacpn8sQ5G08o23kZG0QFPR3DgarOSv6nmdsfY
	GsAybpBlXWea6+vW1dQlpOdS4r6+dirCUlVv8J/ggYSKQ2Ao4+PCcIZVDgp+helyF1py1gIWzJn
	Px9ofKdU8R4yZuP1hL1ly+/yXPe5DHhIdn0pDgSPhZBmyfXwz9lw0c53il5EMtt4DbQpRdopMzm
	PYw+tN5pEU1HC0/eKVmic4aKgnbDg5lMClz9Wllh0sssqjetYO2ZuvOE7YTcq8a4ZbKAM3pMPsk
	7NUoSVl4k6GO/BZi0xIoeIy01f/mWr9M18JXClWF5EnW34q0eR+CmrBbl6ky+at9f1sz0/0Z2ge
	yF3wnJ3vsSKhFaNm9nbkQLS4t9wnLwSlR+jr4lGpNmPqwsF1oYDoU2ImOvpUq1oSOlf/wzKiCig
	58YjpX3H4KAJnYFS4B2ESiLuJ2fIdKNyop2eAdVH9O31EmEGCz53q6RADCPfF+NRnKxvNE5GatW
	PrL8zrUE9bGHunjjWoI46p+KbzwVQNHqq16wuaes1QfQ4gLeJ+WPUF3YnVAnvv+sAiE6an/KENH
	KlW8QzmLgx9RPZoL3tVJItIn0Nl4mm602Fi9FL4GOfVpFqxAMj4FWU4etvedaqQhd7nAe7XL6Hr
	YbsIs7y9SIHa73qNMy28QXZF7HZMvN3nBzQmSSAQKmLluH/O6fwxlMiEfiKNErbN4FtkKAOt7Rs
	rpm5cMmE+Fcatuevxdp4Ou2oN4Ifu6jt/frAgXiqp8dvdl/PWrdZtOrDjZ9cACLNbi3/Fc/Tzfd
	kbO5Bfe20e3JyTc0ip8MCs7pw==
X-Received: by 2002:a05:622a:489b:b0:55d:2e32:fea0 with SMTP id d75a77b69052e-5606c4ba43fmr7776251cf.67.1797658776091;
        Fri, 18 Dec 2026 21:39:36 -0800 (PST)
Received: from runnervmee2he.5yjxokj3yrlu5nnp2cutk0ronh.bx.internal.cloudapp.net ([20.83.159.62])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a6824a1sm7230201cf.23.2026.12.18.21.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:39:35 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: Re: Confirm unsubscribe from netdev@vger.kernel.org
Date: Sat, 19 Dec 2026 05:39:35 +0000
Message-ID: <20261219053914.4003-1-ylh440104@gmail.com>
In-Reply-To: <1797658640-3205040-mlmmj-07714723@vger.kernel.org>
References: <1797658640-3205040-mlmmj-07714723@vger.kernel.org>
To: netdev+confunsub-6030229e750decf4@vger.kernel.org
Cc: linux-raid@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

confirm
